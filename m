From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Mon, 23 Aug 2021 16:44:56 +0000
Message-ID: <135345.c903939121@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-903939121
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will try to bootstrap with 8.10.6-binary.

Hm, same issue, so it's not worth changing the PR from  8.10.5-binary to 8.10.6-binary and I am keeping as it is.

Somebody with better knowledge of GHC + aarch64-darwin and access to M1 needs to takeover this PR ...
