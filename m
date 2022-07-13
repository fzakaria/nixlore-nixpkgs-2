From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.23.3 -> 1.23.4
Date: Wed, 13 Jul 2022 11:24:43 +0000
Message-ID: <181332.c1183100714@nixpkgs.nixlore.dev>
In-Reply-To: <181332@nixpkgs.nixlore.dev>
References: <181332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181332#issuecomment-1183100714
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to include tinycc due to https://github.com/denoland/deno/pull/15139

1. trying to use our tcc
2. otherwise I'll have to add the tcc src/submodule
