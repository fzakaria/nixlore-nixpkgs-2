From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyproj: 3.4.0 -> 3.4.1
Date: Tue, 13 Dec 2022 17:05:20 +0000
Message-ID: <205942.c1349078970@nixpkgs.nixlore.dev>
In-Reply-To: <205942@nixpkgs.nixlore.dev>
References: <205942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205942#issuecomment-1349078970
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually tested by running built binary:
```
./result/bin/pyproj
usage: pyproj [-h] [-v] {sync} ...

pyproj version: 3.4.1 [PROJ version: 9.1.1]

options:
  -h, --help     show this help message and exit
  -v, --verbose  Show verbose debugging version information.

commands:
  {sync}
```
