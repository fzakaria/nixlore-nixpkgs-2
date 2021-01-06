From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Wed, 06 Jan 2021 19:14:53 +0000
Message-ID: <108602.c755542680@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-755542680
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
- python37Packages.entrance
- python37Packages.entrance-with-router-features
- python37Packages.google-music
- python37Packages.sanic-auth
- python37Packages.zigpy-znp
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.google-music
- python38Packages.orm
- python38Packages.sanic-auth
- python38Packages.zigpy-znp
- python39Packages.zigpy-znp

  69 packages built:

- cura
- datasette (python38Packages.datasette)
- gns3-gui
- gns3-server
- home-assistant
- mirage-im
- mitmproxy (python38Packages.mitmproxy)
- octoprint
- pantalaimon
- python37Packages.PyRMVtransport
- python37Packages.aiosqlite
- python37Packages.alerta-server
- python37Packages.bellows
- python37Packages.databases
- python37Packages.datasette
- python37Packages.fastapi
- python37Packages.h11
- python37Packages.httpcore
- python37Packages.httpx
- python37Packages.matrix-nio
- python37Packages.mitmproxy
- python37Packages.openwebifpy
- python37Packages.orm
- python37Packages.pyarlo
- python37Packages.sanic
- python37Packages.sentry-sdk
- python37Packages.starlette
- python37Packages.uvicorn
- python37Packages.wsproto
- python37Packages.zha-quirks
- python37Packages.zigpy
- python37Packages.zigpy-deconz
- python38Packages.PyRMVtransport
- python38Packages.aiosqlite
- python38Packages.alerta-server
- python38Packages.bellows
- python38Packages.databases
- python38Packages.fastapi
- python38Packages.h11
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.matrix-nio
- python38Packages.openwebifpy
- python38Packages.pyarlo
- python38Packages.sanic
- python38Packages.sentry-sdk
- python38Packages.starlette
- python38Packages.uvicorn
- python38Packages.wsproto
- python38Packages.zha-quirks
- python38Packages.zigpy
- python38Packages.zigpy-cc
- python38Packages.zigpy-deconz
- python38Packages.zigpy-xbee
- python38Packages.zigpy-zigate
- python39Packages.aiosqlite
- python39Packages.bellows
- python39Packages.h11
- python39Packages.matrix-nio
- python39Packages.mitmproxy
- python39Packages.openwebifpy
- python39Packages.wsproto
- python39Packages.zha-quirks
- python39Packages.zigpy
- python39Packages.zigpy-cc
- python39Packages.zigpy-deconz
- python39Packages.zigpy-xbee
- python39Packages.zigpy-zigate
- weechatScripts.weechat-matrix
