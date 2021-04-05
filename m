From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix home-assistant building
Date: Mon, 05 Apr 2021 00:06:30 +0000
Message-ID: <118512.c813120597@nixpkgs.nixlore.dev>
In-Reply-To: <118512@nixpkgs.nixlore.dev>
References: <118512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118512#issuecomment-813120597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Odd mixture between pythonPackages and python3Packages. You surely meant the latter everywhere, no?

I never write the prefixes myself but use this git hook instead https://gist.github.com/SuperSandro2000/77439b7eb5f7a0da6967524190a4ce8f. So yeah I meant python3Packages everywhere.
It did not apply to the one commit because I repurposed it from jonringer.
