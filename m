From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libmicrohttpd_0_9_70: drop
Date: Sun, 09 Oct 2022 12:20:32 +0000
Message-ID: <195217.c1272530587@nixpkgs.nixlore.dev>
In-Reply-To: <195217@nixpkgs.nixlore.dev>
References: <195217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195217#issuecomment-1272530587
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't backport a package drop to stable, but we _can_ mark it with `knownVulnerabilities`
