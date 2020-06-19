From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fix python3.pkgs.eye3d/python3.pkgs.python-engineio
Date: Fri, 19 Jun 2020 10:36:16 +0000
Message-ID: <91087.c646565163@nixpkgs.nixlore.dev>
In-Reply-To: <91087@nixpkgs.nixlore.dev>
References: <91087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91087#issuecomment-646565163
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still some broken packages but strictly better than before:

```
10 packages failed to build:
ape home-assistant lexicon pantalaimon python38Packages.aioresponses python38Packages.sunpy python38Packages.zeep python38Packages.zha-quirks python38Packages.zigpy python38
Packages.zigpy-deconz

20 packages built:
abcde appdaemon gdbgui gpodder python37Packages.astral python37Packages.eyeD3 python37Packages.flask-socketio python37Packages.hass-nabucasa python37Packages.pycognito pytho
n37Packages.python-engineio python37Packages.python-socketio python38Packages.astral python38Packages.asynctest python38Packages.eyeD3 python38Packages.flask-socketio python
38Packages.hass-nabucasa python38Packages.pycognito python38Packages.python-engineio python38Packages.python-socketio stig
```
