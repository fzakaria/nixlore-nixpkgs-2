From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.48.0 -> 1.49.0
Date: Thu, 07 Jan 2021 11:00:27 +0000
Message-ID: <108635.c756046067@nixpkgs.nixlore.dev>
In-Reply-To: <108635@nixpkgs.nixlore.dev>
References: <108635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108635#issuecomment-756046067
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rust 1.49.0 contains bootstrap also for `aarch64-apple-darwin`, but we bootstrap from one version prior (1.48.0), which does not have bootstrap for `aarch64-apple-darwin`.
> 
> Do we want to bootstrap `aarch64-apple-darwin` from 1.49.0?

makes sense.
