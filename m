From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions/rust-analyzer: pin rollup dep to avoid regression.
Date: Sun, 08 Aug 2021 13:14:51 +0000
Message-ID: <133122.c894795912@nixpkgs.nixlore.dev>
In-Reply-To: <133122@nixpkgs.nixlore.dev>
References: <133122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133122#issuecomment-894795912
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose the long-term solution will be to switch to buildVscodeMarketplaceExtension

That's possible. It's just I that don't like it since the rollup-ed js is quite like binary distributed programs.
