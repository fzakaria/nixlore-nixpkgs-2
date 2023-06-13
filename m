From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc11: 11.3.0 -> 11.4.0
Date: Tue, 13 Jun 2023 11:36:29 +0000
Message-ID: <235728.c1589125405@nixpkgs.nixlore.dev>
In-Reply-To: <235728@nixpkgs.nixlore.dev>
References: <235728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235728#issuecomment-1589125405
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to master.
Also changed all `isDarwin` to `true` on my local machine to fix the `patchPhase` (namely this one patch).
