From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python: python2 -> python3
Date: Tue, 24 Nov 2020 21:04:07 +0000
Message-ID: <104803.c733232072@nixpkgs.nixlore.dev>
In-Reply-To: <104803@nixpkgs.nixlore.dev>
References: <104803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104803#issuecomment-733232072
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will leave this running however it may take a while.

```
 ~/D/O/nixpkgs   python2to3  nix-shell -p nixpkgs-review --run "nixpkgs-review pr 104803"      Tue 24 Nov 2020 09:01:17 PM UTC
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/104803/head:refs/nixpkgs-review/1
```
