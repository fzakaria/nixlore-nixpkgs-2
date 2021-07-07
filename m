From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3-{gui,server}: 2.2.18 -> 2.2.22
Date: Wed, 07 Jul 2021 07:57:34 +0000
Message-ID: <125657.c875379139@nixpkgs.nixlore.dev>
In-Reply-To: <125657@nixpkgs.nixlore.dev>
References: <125657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125657#issuecomment-875379139
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125657` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build:

- dyndnsc
- esphome
- platformio
- python38Packages.dependency-injector
- python38Packages.fastapi
- python38Packages.json-logging
- python38Packages.starlette
- python39Packages.dependency-injector
- python39Packages.fastapi
- python39Packages.json-logging
- python39Packages.starlette

  36 packages built:

- datasette (python38Packages.datasette)
- gns3-gui
- gns3-server
- home-assistant
- matrix-commander
- mirage-im
- opsdroid
- pantalaimon
- python38Packages.adb-shell
- python38Packages.aiofiles
- python38Packages.androidtv
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.matrix-nio
- python38Packages.pure-python-adb
- python38Packages.pyinsteon
- python38Packages.pytest-sanic
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-testing
- python38Packages.yalexs
- python39Packages.adb-shell
- python39Packages.aiofiles
- python39Packages.androidtv
- python39Packages.datasette
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.matrix-nio
- python39Packages.pure-python-adb
- python39Packages.pyinsteon
- python39Packages.pytest-sanic
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing
- python39Packages.yalexs
- weechatScripts.weechat-matrix
