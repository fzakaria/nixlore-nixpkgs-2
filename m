From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: make usage of luaPackages less confusing
Date: Wed, 26 Oct 2022 12:44:52 +0000
Message-ID: <195732.c1291978492@nixpkgs.nixlore.dev>
In-Reply-To: <195732@nixpkgs.nixlore.dev>
References: <195732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195732#issuecomment-1291978492
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, when I just override unstable neovim [like in this code](https://github.com/573/nix-config-1/commit/cc92b690eddde50bf040ead0db5cd0739b67ed78#diff-f1549809793017aa9fd0a51bcaab8d550c5db8d4379f68f9da11a51ae4d189bdR114) using it in my packages list [as to be seen here](https://github.com/573/nix-config-1/commit/cc92b690eddde50bf040ead0db5cd0739b67ed78#diff-1fcfa110ff2c29ddcc490f0018692cf47d4854fb4ac10ab68e255386bdd44376R71) I get at least v0.8 neovim with the cmp* plugins I wish to use as of currently.

How to now use the neovim-nightly provided by neovim-nightly-overlay is obviously (now for me) another topic, sorry for the noise.
