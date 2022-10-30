From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: make kpackage able to resolve dependencies
Date: Sun, 30 Oct 2022 19:02:04 +0000
Message-ID: <198287.c1296328101@nixpkgs.nixlore.dev>
In-Reply-To: <198287@nixpkgs.nixlore.dev>
References: <198287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198287#issuecomment-1296328101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the commit to my config, rebuild, reboot and then tried to install a global theme via the settings program.

```
$ ls $KPACKAGE_DEP_RESOLVERS_PATH
 knshandler
```
