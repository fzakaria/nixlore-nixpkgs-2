From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootstrap-tools: disable iconv for the `hello` test
Date: Mon, 07 Feb 2022 23:17:21 +0000
Message-ID: <158517.r875355818@nixpkgs.nixlore.dev>
In-Reply-To: <158517@nixpkgs.nixlore.dev>
References: <158517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158517#pullrequestreview-875355818
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build pkgs/stdenv/darwin/make-bootstrap-tools.nix -A test` builds on x86_64-darwin

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
