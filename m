From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Thu, 07 Jan 2021 06:32:32 +0000
Message-ID: <108602.c755916890@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-755916890
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108602` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- python39Packages.databases
- python39Packages.fastapi
- python39Packages.httpcore
- python39Packages.orm
- python39Packages.pyarlo
- python39Packages.starlette
- python39Packages.uvicorn

  13 packages failed to build:

- google-music-scripts
- python37Packages.audio-metadata
- python37Packages.google-music
- python37Packages.google-music-proto
- python37Packages.google-music-utils
- python37Packages.labelbox
- python38Packages.audio-metadata
- python38Packages.google-music
- python38Packages.google-music-proto
- python38Packages.google-music-utils
- python38Packages.labelbox
- python38Packages.orm
- tts

  144 packages built:

- apache-airflow (python37Packages.apache-airflow)
- appdaemon
- check_systemd
- cura
- datasette (python38Packages.datasette)
- elasticsearch-curator
- esphome
- evdevremapkeys
- gns3-gui
- gns3-server
- home-assistant
- keepkey_agent (python38Packages.keepkey_agent)
- ledger_agent (python38Packages.ledger_agent)
- luigi
- mirage-im
- mitmproxy (python38Packages.mitmproxy)
- mnemosyne
- octoprint
- pantalaimon
- python37Packages.PyRMVtransport
- python37Packages.aiosqlite
- python37Packages.alerta-server
- python37Packages.ansible-kernel
- python37Packages.ansible-runner
- python37Packages.async-upnp-client
- python37Packages.bellows
- python37Packages.clldutils
- python37Packages.csvw
- python37Packages.databases
- python37Packages.datasette
- python37Packages.entrance
- python37Packages.entrance-with-router-features
- python37Packages.fastapi
- python37Packages.gtts
- python37Packages.h11
- python37Packages.httpcore
- python37Packages.httpx
- python37Packages.keepkey_agent
- python37Packages.ledger_agent
- python37Packages.libagent
- python37Packages.matrix-nio
- python37Packages.mitmproxy
- python37Packages.nagiosplugin
- python37Packages.ndjson
- python37Packages.nestedtext
- python37Packages.openwebifpy
- python37Packages.orm
- python37Packages.phonemizer
- python37Packages.pyarlo
- python37Packages.pyhs100
- python37Packages.python-daemon
- python37Packages.rfc3986
- python37Packages.salmon-mail
- python37Packages.sanic
- python37Packages.sanic-auth
- python37Packages.segments
- python37Packages.sentry-sdk
- python37Packages.starlette
- python37Packages.tbm-utils
- python37Packages.toggl-cli
- python37Packages.trezor_agent
- python37Packages.twine
- python37Packages.uvicorn
- python37Packages.voluptuous
- python37Packages.voluptuous-serialize
- python37Packages.wsproto
- python37Packages.zha-quirks
- python37Packages.zigpy
- python37Packages.zigpy-deconz
- python37Packages.zigpy-znp
- python38Packages.PyRMVtransport
- python38Packages.aiosqlite
- python38Packages.alerta-server
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.async-upnp-client
- python38Packages.bellows
- python38Packages.clldutils
- python38Packages.csvw
- python38Packages.databases
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.fastapi
- python38Packages.gtts
- python38Packages.h11
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.libagent
- python38Packages.matrix-nio
- python38Packages.nagiosplugin
- python38Packages.ndjson
- python38Packages.nestedtext
- python38Packages.openwebifpy
- python38Packages.phonemizer
- python38Packages.pyarlo
- python38Packages.pyhs100
- python38Packages.python-daemon
- python38Packages.rfc3986
- python38Packages.salmon-mail
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.segments
- python38Packages.sentry-sdk
- python38Packages.starlette
- python38Packages.tbm-utils
- python38Packages.toggl-cli
- trezor_agent (python38Packages.trezor_agent)
- python38Packages.twine
- python38Packages.uvicorn
- python38Packages.voluptuous
- python38Packages.voluptuous-serialize
- python38Packages.wsproto
- python38Packages.zha-quirks
- python38Packages.zigpy
- python38Packages.zigpy-cc
- python38Packages.zigpy-deconz
- python38Packages.zigpy-xbee
- python38Packages.zigpy-zigate
- python38Packages.zigpy-znp
- python39Packages.aiosqlite
- python39Packages.async-upnp-client
- python39Packages.bellows
- python39Packages.clldutils
- python39Packages.csvw
- python39Packages.h11
- python39Packages.matrix-nio
- python39Packages.mitmproxy
- python39Packages.nestedtext
- python39Packages.openwebifpy
- python39Packages.phonemizer
- python39Packages.pyhs100
- python39Packages.rfc3986
- python39Packages.segments
- python39Packages.voluptuous
- python39Packages.voluptuous-serialize
- python39Packages.wsproto
- python39Packages.zha-quirks
- python39Packages.zigpy
- python39Packages.zigpy-cc
- python39Packages.zigpy-deconz
- python39Packages.zigpy-xbee
- python39Packages.zigpy-zigate
- python39Packages.zigpy-znp
- weechatScripts.weechat-matrix
