From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: doInstallCheck = true
Date: Mon, 14 Sep 2020 18:55:47 +0000
Message-ID: <97967.c692247506@nixpkgs.nixlore.dev>
In-Reply-To: <97967@nixpkgs.nixlore.dev>
References: <97967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97967#issuecomment-692247506
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to hang here:
```
[1/0/3 built] building knot-dns-3.0.0 (checkPhase): knot/test_zonedb................ok
```
