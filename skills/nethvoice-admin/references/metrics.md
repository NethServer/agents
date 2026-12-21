# NethVoice and NethVoice Proxy telemetry

## Availability and labels

The first stable tags containing the module exporters are NethVoice **1.8.0** and NethVoice Proxy **1.8.0**. The NethVoice Grafana dashboard also ships from NethVoice **1.8.0**. The integration requires NS8 Core **3.24.0** or later for module export and Metrics **1.7.0** or later for module alert rules. Check the installed Core, Metrics, PBX and proxy versions and discover the actual series, especially on testing or backported builds. On older PBXs, verify Prometheus collection even if a local Asterisk metrics endpoint is available. [NethVoice 1.8.0 monitoring](https://github.com/nethesis/ns8-nethvoice/tree/1.8.0#monitoring-and-alerts) · [Proxy 1.8.0 alerts](https://github.com/nethesis/ns8-nethvoice-proxy/tree/1.8.0#alerts) · [NS8 module metrics](https://nethserver.github.io/ns8-core/modules/metrics/)

The node runs `export-metrics` every five minutes and publishes its output through `node_exporter`. Prometheus may scrape more often, repeating the last export. Both modules still export metrics with their alerts disabled, and NethVoice still publishes its per-instance Grafana dashboard. An empty alert table can mean the rules are disabled. The dashboard shows trends and can miss calls or state changes between exports. [NethVoice Grafana dashboard](https://github.com/nethesis/ns8-nethvoice/blob/1.8.0/imageroot/etc/metrics/dashboards/nethvoice-overview.json)

`module` identifies the exporting instance. Metrics copies it to `module_id` on these node series. For proxy trunk series both labels identify the **proxy**, while `nethvoice` identifies the **PBX served by that proxy**. Scope those series by verified node, proxy and PBX together. For PBX series, use the PBX as `module_id`. For proxy-wide service or collector series, use the proxy as `module_id` without a PBX selector. Use `module` if discovery shows that your deployment only has that label. [NS8 module labels](https://nethserver.github.io/ns8-core/modules/metrics/#rules) · [Proxy exporter](https://github.com/nethesis/ns8-nethvoice-proxy/blob/1.8.0/imageroot/pypkg/proxymetrics/kamailio.py)

## What the metrics show

| Signal | Metrics and interpretation |
| --- | --- |
| PBX call activity | `asterisk_calls_count` and `asterisk_channels_count` are active-call and active-channel gauges. A call can have several channels. `asterisk_calls_sum` is the processed-call counter. Apply `increase` before aggregating and check resets against `asterisk_core_uptime_seconds`. Use separate evidence for answered calls, setup latency and audio quality. |
| PBX endpoint state | `asterisk_endpoints_state` codes are `0` unknown, `1` offline and `2` online. For the dashboard's phone count, exclude `resource="anonymous"` and known trunk endpoints. Follow the dashboard's `label_replace` from `nethvoice_trunk_endpoint_state`'s `trunk` to `resource` before matching within the selected PBX. Apply those exclusions inside Prometheus and use the phone denominator only if the trunk check is available and fresh. Use bounded registration evidence to count registration failures. |
| PBX service and collector health | `nethvoice_service_up{service}` is the systemd-derived service state. `nethvoice_service_restarts_total{service}` counts automatic restarts. `nethvoice_exporter_collector_up{collector}` records whether a check succeeded. For instance, inspect `collector="asterisk"` for call and endpoint metrics and `collector="systemd"` for service state. |
| Proxy service and collector health | `nethvoice_proxy_service_up{service}` and `nethvoice_proxy_service_restarts_total{service}` cover Kamailio, PostgreSQL, Redis and RTPengine where applicable. `nethvoice_proxy_exporter_collector_up{collector}` reports `systemd` and `kamailio` check status. Check `kamailio` before interpreting trunk data. |
| Proxy trunk REGISTER and OPTIONS | `nethvoice_proxy_trunk_registration_status_code` records the last SIP status for a relayed provider registration. The proxy rules distinguish rejection (`>= 300` excluding `408`) from timeout (`408`). `nethvoice_proxy_trunk_options_status_code` records the last status for an IP trunk's SIP OPTIONS check. The proxy rule treats `408` as timeout and only covers providers that have answered OPTIONS before. Asterisk can count the proxy-generated `408` as an answer. Use the proxy reading to check for a silent provider and use call evidence to verify routing. |

Service `up=1` can include a unit starting or waiting for an automatic restart. An absent service gauge can mean a unit is not expected to run. Use reset-aware increases for restart counters, which can reset on a manual restart. Correlate service trends with bounded logs and the expected units for that instance. [PBX service rules](https://github.com/nethesis/ns8-nethvoice/blob/1.8.0/imageroot/etc/metrics/alert-rules/nethvoice-services.yml) · [Proxy service rules](https://github.com/nethesis/ns8-nethvoice-proxy/blob/1.8.0/imageroot/etc/metrics/alert-rules/proxy-services.yml)

Proxy trunk status covers tracked **UDP** traffic. Over TCP and TLS, Asterisk uses an ephemeral source port and the proxy cannot attribute it to the PBX using its dispatcher address. Missing proxy series can also reflect absent, expired or unsupported checks. Direct provider trunks have separate PBX checks where supported. Diagnose phone registrations with PBX endpoint and contact evidence. [PBX trunk rules](https://github.com/nethesis/ns8-nethvoice/blob/1.8.0/imageroot/etc/metrics/alert-rules/nethvoice-telephony.yml) · [Proxy trunk rules](https://github.com/nethesis/ns8-nethvoice-proxy/blob/1.8.0/imageroot/etc/metrics/alert-rules/proxy-telephony.yml)

## Check freshness before interpreting values

- Check the expected node target, `up`, latest samples and coverage over the incident. Compare the relevant `collector_up` series over the same interval. On a fresh export, `0` means that check failed or could not run, and its data may be absent. Other checks can still succeed. Disabled checks can be absent.
- A failed module export can leave its previous textfile in place, including the previous `collector_up=1`. A new scrape timestamp only dates the scrape. The PBX dashboard checks for changes in `asterisk_core_uptime_seconds` over 15 minutes. With adequate coverage, advancing uptime corroborates fresh Asterisk data. Flat uptime or missing samples require checking the collector, module state, and bounded `refresh-module-metrics.service` and `node_exporter.service` logs. A flat calls gauge with advancing uptime can be a healthy idle PBX. An uptime drop calls for a restart check.
- For proxy data, check collector health, module and service state, and bounded collector logs. Check for retained output or textfile errors. Unchanged successful exports can keep the same file modification time, so neither an old modification time nor a flat SIP code establishes a stalled collector. If freshness remains uncertain, report it as such. [NS8 module collector failures and file behavior](https://nethserver.github.io/ns8-core/modules/metrics/#failures)

## Bounded Pointer queries

On an authorized SOS session, start with `what-is-it` and independently verify the node identity. Discover the PBX, proxy and Metrics module placement. Use `prometheus-query` on the verified node that hosts Metrics, with its exact module ID in the tool's `module` argument. In the PromQL, `node` scopes the observed series to the node hosting the PBX or proxy. Check the deployed Pointer capability. On authenticated Metrics builds, HTTP 401 or 403 is an access failure. If an older adapter hides the response status, report a query failure with access unverified. Keep credentials on the node. [Pointer authentication support](https://github.com/Tbaile/pointer/pull/2)

Discover metric names using `label_values` on `__name__` with a narrow selector and time window. Use scoped `label_values` only for safe dimensions such as `node`, `target_type`, `module`, `module_id` or `nethvoice`. Avoid `series` on endpoint or trunk families, raw vectors, and label discovery on `resource`, `id`, `trunk`, `proxy_trunk`, or SIP/address labels. Those results can expose identities before report redaction. Aggregate inside Prometheus and share only counts, units, time, coverage and scope. Follow [sensitive data handling](sensitive-data.md) for any companion evidence.

Both examples use synthetic IDs and the verified node-exported `target_type="node"`. Use `endpoint="query_range"`, absolute UTC `start` and `end` around the symptom, and `step="300s"`. For example, use `2026-10-14T10:00:00Z` through `2026-10-14T10:30:00Z`. Check coverage back to the full lookback used by the query. If discovery yields duplicate scrape targets, include the selector for the intended target before counting.

### PBX processed calls

```promql
sum(increase(asterisk_calls_sum{node="7",target_type="node",module_id="nethvoice1"}[15m]))
```

Each value estimates processed calls in the trailing 15 minutes. Adjacent windows overlap. For an incident total, compare the counter from the last fresh export at or before the start with the first fresh export at or after the end. Use the same PBX, check coverage and resets against Asterisk uptime, and report the difference with the export-to-export interval it covers. Calls from a short incident can first appear in the export after it ends. If a boundary export is missing or a reset makes the comparison unreliable, report the total as unavailable.

To compare concurrent work, use the same scope and interval with `sum` of `asterisk_calls_count` or `asterisk_channels_count` directly. Flag gaps and stale exports. Use independent current-state evidence before any active-call safety decision.

### Affected proxy trunks

```promql
sum(nethvoice_proxy_trunk_registration_status_code{node="7",target_type="node",module_id="nethvoice-proxy1",nethvoice="nethvoice1"} >= bool 300)
```

This counts observed REGISTER series in rejection or timeout at each step. For OPTIONS, use the same selector with `nethvoice_proxy_trunk_options_status_code` and `== bool 408`. For each check, use `count` of the same scoped metric without the comparison for its observed denominator. Report the two checks separately. A measured zero means no failure codes in the retained observations. An empty result or failed collector leaves coverage unknown. Avoid adding zero defaults or treating the sum of both checks as a count of distinct trunks.

A fresh export can carry an old SIP result. Proxy 1.8.0 retains REGISTER results for up to 25 hours and OPTIONS results for up to one hour. Some failure codes expire after 15 minutes. Check whether the denominator shrank when the failure count fell. Confirm recovery with a later successful SIP observation for the affected trunk. If that evidence is unavailable, report recovery as unverified. Keep trunk identifiers out of the results and report. [Proxy result retention](https://github.com/nethesis/ns8-nethvoice-proxy/blob/1.8.0/README.md#L150-L181)
