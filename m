From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] electrum: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
Date: Thu, 08 Oct 2020 07:18:01 +0000
Message-ID: <99982.c705381929@nixpkgs.nixlore.dev>
In-Reply-To: <99982@nixpkgs.nixlore.dev>
References: <99982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99982#issuecomment-705381929
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix run nixpkgs.electrum --command electrum
```
Curiously, works for me on Wayland (sway)
