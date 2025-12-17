From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter update script: Gitlab support
Date: Wed, 17 Dec 2025 17:45:19 +0000
Message-ID: <199566.c3666474843@nixpkgs.nixlore.dev>
In-Reply-To: <199566@nixpkgs.nixlore.dev>
References: <199566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199566#issuecomment-3666474843
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gitlab is supported for grammar sources, at least as of #408414. The other part of this one is adding https://gitlab.com/WhyNotHugo/tree-sitter-jsonc, which hasn't actually been updated since late 2021 — don't know if we still need to add it?
