From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Wed, 13 Oct 2021 22:45:33 +0000
Message-ID: <141583.c942774512@nixpkgs.nixlore.dev>
In-Reply-To: <141583@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#issuecomment-942774512
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please follow https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md



the exeprefix and mapprefix will most likely need some changing in the module 
```
ls /var/run/current-system/sw
bin  etc  lib  sbin  share
```
