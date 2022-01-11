From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.poetry: disable failing test
Date: Tue, 11 Jan 2022 14:59:48 +0000
Message-ID: <154566.c1010047179@nixpkgs.nixlore.dev>
In-Reply-To: <154566@nixpkgs.nixlore.dev>
References: <154566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154566#issuecomment-1010047179
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 154566` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- awslimitchecker
- cmake-language-server
- home-assistant
- python310Packages.aria2p
- python310Packages.elegy
- python310Packages.jedi-language-server
- python310Packages.versionfinder
- python39Packages.elegy
- python39Packages.jedi-language-server
- python39Packages.versionfinder

  47 packages built:

- ioccheck
- poetry2conda (python39Packages.poetry2conda)
- python310Packages.aioeafm
- python310Packages.aiogithubapi
- python310Packages.aiomodernforms
- python310Packages.backoff
- python310Packages.censys
- python310Packages.geocachingapi
- python310Packages.hypothesis-auto
- python310Packages.poetry
- python310Packages.poetry2conda
- python310Packages.pyairnow
- python310Packages.pyiqvia
- python310Packages.pyopenuv
- python310Packages.pyprosegur
- python310Packages.pysnow
- python310Packages.python-miio
- python310Packages.simplisafe-python
- python310Packages.tesla-wall-connector
- python310Packages.teslajsonpy
- python310Packages.toonapi
- python310Packages.velbus-aio
- python310Packages.wled
- python310Packages.yalesmartalarmclient
- python39Packages.aioeafm
- python39Packages.aiogithubapi
- python39Packages.aiomodernforms
- python39Packages.aria2p
- python39Packages.backoff
- python39Packages.censys
- python39Packages.geocachingapi
- python39Packages.hypothesis-auto
- python39Packages.poetry
- python39Packages.pyairnow
- python39Packages.pyiqvia
- python39Packages.pyopenuv
- python39Packages.pyprosegur
- python39Packages.pysnow
- python39Packages.python-miio
- python39Packages.simplisafe-python
- python39Packages.tesla-wall-connector
- python39Packages.teslajsonpy
- python39Packages.toonapi
- python39Packages.velbus-aio
- python39Packages.wled
- python39Packages.yalesmartalarmclient
- theharvester
