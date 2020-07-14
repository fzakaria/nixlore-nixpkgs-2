From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: Fix build flags
Date: Tue, 14 Jul 2020 19:23:29 +0000
Message-ID: <93128.r448397624@nixpkgs.nixlore.dev>
In-Reply-To: <93128@nixpkgs.nixlore.dev>
References: <93128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93128#pullrequestreview-448397624
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm that this fixes the rustup issue.
Some packages I tested with nixpkgs-review, all succeeded: `rustup`, `rls`, `alacritty`, `mdbook`, `ripgrep`, `rustfmt`, `sd`

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
