From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.pyviz-comms: 0.7.6 -> 2.1.0
Date: Thu, 26 Aug 2021 15:56:55 +0000
Message-ID: <135233.r739661481@nixpkgs.nixlore.dev>
In-Reply-To: <135233@nixpkgs.nixlore.dev>
References: <135233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135233#pullrequestreview-739661481
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

causes a regression in datashader

```
https://github.com/NixOS/nixpkgs/pull/135233

2 packages failed to build:
python38Packages.datashader python39Packages.datashader

12 packages built:
python38Packages.holoviews python38Packages.hvplot python38Packages.intake python38Packages.nbsmoke python38Packages.panel python38Packages.pyviz-comms python39Packages.holoviews python39Packages.hvplot python39Packages.intake python39Packages.nbsmoke python39Packages.panel python39Packages.pyviz-comms
```
