From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: Fix segfault handling null paths
Date: Mon, 10 Jul 2023 20:19:31 +0000
Message-ID: <242527.c1629674250@nixpkgs.nixlore.dev>
In-Reply-To: <242527@nixpkgs.nixlore.dev>
References: <242527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242527#issuecomment-1629674250
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on `staging` because the change causes 4891 derivations on `x86_64-linux` to be rebuilt.
