From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Rust sysroot
Date: Fri, 10 Feb 2023 13:41:50 +0000
Message-ID: <215408.c1425828467@nixpkgs.nixlore.dev>
In-Reply-To: <215408@nixpkgs.nixlore.dev>
References: <215408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215408#issuecomment-1425828467
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW for reference https://github.com/alamgu/alamgu/tree/develop/stdlib is more up to date than what is in Nixpkgs today. I would love to deduplicate that with this. Note that unlike Nixpkgs, I can use the IFD features of `crate2nix` for that.
