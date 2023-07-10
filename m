From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions: prevent `buildPecl` to always use the same version of PHP
Date: Mon, 10 Jul 2023 17:23:05 +0000
Message-ID: <242655.c1629397309@nixpkgs.nixlore.dev>
In-Reply-To: <242655@nixpkgs.nixlore.dev>
References: <242655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242655#issuecomment-1629397309
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> php81Extensions.mongodb php81Extensions.datadog_trace

These build successfully on my aarch64-darwin machine. (couldn't do nixpkgs-review because of #242680)

[log](https://gist.github.com/2xsaiko/b0f731b099b2a8034cdf5128af2f7679)
