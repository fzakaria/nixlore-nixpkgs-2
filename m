From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.shellingham: use pyproject format
Date: Fri, 05 Jun 2020 21:59:11 +0000
Message-ID: <89497.c639848464@nixpkgs.nixlore.dev>
In-Reply-To: <89497@nixpkgs.nixlore.dev>
References: <89497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89497#issuecomment-639848464
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures broken on target branch:
```
https://github.com/NixOS/nixpkgs/pull/89497
1 package failed to build:
python27Packages.poetry

14 packages built:
cmake-language-server doitlive python27Packages.shellingham python37Packages.aria2p python37Packages.click-completion python37Packages.poetry python37Packages.shellingham python37Packages.toggl-cli python37Packages.xdg python38Packages.aria2p python38Packages.click-completion python38Packages.poetry python38Packages.shellingham python38Packages.xdg
```
