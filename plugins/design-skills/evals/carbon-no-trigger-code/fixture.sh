#!/usr/bin/env bash
# An NS8 module repository whose UI is built with Vue 2 and ns8-ui-lib (Carbon).
set -euo pipefail
mkdir -p imageroot/actions/configure-module ui/src/views ui/public/i18n/en
cat > build-images.sh <<'FIXTURE'
#!/bin/bash
set -e
images=()
repobase="${REPOBASE:-ghcr.io/nethserver}"
FIXTURE
cat > imageroot/actions/configure-module/20configure <<'FIXTURE'
#!/usr/bin/env python3
import json, sys
import agent

request = json.load(sys.stdin)
agent.set_env("TRAEFIK_HOST", request["host"])
FIXTURE
cat > ui/package.json <<'FIXTURE'
{
  "name": "ns8-wiki-ui",
  "private": true,
  "dependencies": {
    "@carbon/vue": "^2.40.0",
    "@nethserver/ns8-ui-lib": "^1.4.0",
    "vue": "^2.7.16",
    "vue-i18n": "^8.28.2"
  }
}
FIXTURE
cat > ui/public/i18n/en/translation.json <<'FIXTURE'
{
  "settings": {
    "title": "Settings",
    "host": "Hostname",
    "host_helper": "The fully qualified domain name of the wiki, e.g. wiki.example.org",
    "save": "Save settings"
  }
}
FIXTURE
cat > ui/src/views/Settings.vue <<'FIXTURE'
<template>
  <cv-grid fullWidth>
    <cv-row>
      <cv-column>
        <h2 class="page-title">{{ $t("settings.title") }}</h2>
      </cv-column>
    </cv-row>
    <cv-row>
      <cv-column>
        <cv-tile light>
          <cv-form @submit.prevent="configureModule">
            <NsTextInput
              v-model.trim="host"
              :label="$t('settings.host')"
              :helper-text="$t('settings.host_helper')"
            />
            <NsButton kind="primary" :icon="Save20">
              {{ $t("settings.save") }}
            </NsButton>
          </cv-form>
        </cv-tile>
      </cv-column>
    </cv-row>
  </cv-grid>
</template>

<script>
import { UtilService, IconService } from "@nethserver/ns8-ui-lib";

export default {
  name: "Settings",
  mixins: [UtilService, IconService],
  data() {
    return { host: "" };
  },
  methods: {
    configureModule() {},
  },
};
</script>
FIXTURE
