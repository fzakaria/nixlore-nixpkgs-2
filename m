From: "fishy" <fishy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We should make all .desktop files executable
Date: Mon, 28 Dec 2020 19:37:29 +0000
Message-ID: <107826.c751839979@nixpkgs.nixlore.dev>
In-Reply-To: <107826@nixpkgs.nixlore.dev>
References: <107826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107826#issuecomment-751839979
X-GitHub-Login: fishy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did already add the path to my `$XDG_DATA_DIRS`, FWIW:

```
$ env | grep XDG_DATA_DIRS
XDG_DATA_DIRS=/home/fishy/.nix-profile/share:/home/fishy/.local/share:/usr/local/share/:/usr/share/
```
