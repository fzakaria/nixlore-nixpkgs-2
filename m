From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cardinal: 22.10 -> 22.11
Date: Wed, 07 Dec 2022 09:03:57 +0000
Message-ID: <203411.c1340615447@nixpkgs.nixlore.dev>
In-Reply-To: <203411@nixpkgs.nixlore.dev>
References: <203411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203411#issuecomment-1340615447
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should really fix the darwin build or mark darwin as broken so we don't have to [check](https://hydra.nixos.org/job/nixpkgs/trunk/cardinal.x86_64-darwin) whether this is a regression on every merge :upside_down_face:
