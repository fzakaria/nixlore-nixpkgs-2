From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.wheel is out of date, and updating it requires bootstraping packaging?
Date: Sat, 05 Dec 2020 18:32:21 +0000
Message-ID: <105974.c739331914@nixpkgs.nixlore.dev>
In-Reply-To: <105974@nixpkgs.nixlore.dev>
References: <105974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105974#issuecomment-739331914
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is in staging next:
```
$ nix eval -f default.nix python3Packages.wheel.version
"0.35.1"
```
#105584
