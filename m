From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: Support building from Git checkouts
Date: Mon, 10 Jan 2022 16:29:31 +0000
Message-ID: <154129.c1009063451@nixpkgs.nixlore.dev>
In-Reply-To: <154129@nixpkgs.nixlore.dev>
References: <154129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154129#issuecomment-1009063451
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Enzime `yodl` is linux-only, so this breaks `zsh` on darwin!

Interesting: https://github.com/Homebrew/homebrew-core/blob/1f8a700f73f3aeae58d57da34f86a7826b38c37a/Formula/zsh.rb#L66-L68
