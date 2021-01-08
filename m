From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Fri, 08 Jan 2021 20:06:39 +0000
Message-ID: <108602.c756967897@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-756967897
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108602` [1](https://github.com/Mic92/nixpkgs-review
)

  3 package marked as broken and skipped:
- python39Packages.httpcore
  - python39Packages.pyarlo
  - python39Packages.uvicorn

  1 package failed to build:
- google-music-scripts

  81 package built:
- appdaemon
  - datasette (python38Packages.datasette)
  - elasticsearch-curator
  - esphome
  - home-assistant
  - mirage-im
  - mitmproxy (python38Packages.mitmproxy)
  - pantalaimon
  - python37Packages.PyRMVtransport
  - python37Packages.async-upnp-client
  - python37Packages.bellows
  - python37Packages.datasette
  - python37Packages.entrance
  - python37Packages.entrance-with-router-features
  - python37Packages.google-music
  - python37Packages.h11
  - python37Packages.httpcore
  - python37Packages.httpx
  - python37Packages.matrix-nio
  - python37Packages.mitmproxy
  - python37Packages.nestedtext
  - python37Packages.openwebifpy
  - python37Packages.pyarlo
  - python37Packages.pyhs100
  - python37Packages.sanic
  - python37Packages.sanic-auth
  - python37Packages.uvicorn
  - python37Packages.voluptuous
  - python37Packages.voluptuous-serialize
  - python37Packages.wsproto
  - python37Packages.zha-quirks
  - python37Packages.zigpy
  - python38Packages.zigpy-cc
  - python38Packages.zigpy-deconz
  - python38Packages.zigpy-xbee
  - python38Packages.zigpy-zigate
  - python38Packages.zigpy-znp
  - python39Packages.async-upnp-client
  - python39Packages.bellows
  - python39Packages.h11
  - python39Packages.matrix-nio
  - python39Packages.mitmproxy
  - python39Packages.nestedtext
  - python39Packages.openwebifpy
  - python39Packages.pyhs100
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
