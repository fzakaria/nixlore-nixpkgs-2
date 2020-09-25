From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.2.17 -> 0.8.24
Date: Fri, 25 Sep 2020 20:25:18 +0000
Message-ID: <98785.r496809681@nixpkgs.nixlore.dev>
In-Reply-To: <98785@nixpkgs.nixlore.dev>
References: <98785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98785#pullrequestreview-496809681
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just build with `SKIP_WASM_BUILD=1` and than you don't need nightly.
