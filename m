From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groovy-language-server: init at 2023-03-20
Date: Mon, 28 Aug 2023 17:24:16 +0000
Message-ID: <250945.c1696067265@nixpkgs.nixlore.dev>
In-Reply-To: <250945@nixpkgs.nixlore.dev>
References: <250945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250945#issuecomment-1696067265
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand at all what is happening, the derivation builds nicely on my machine, but does not with ofborg. In addition it seems that the hashes are not the same between aarch64 & x86_64 and I'm not really sure how to fix that.

I'm more inclined to drop this, as packaging java seems a big problem...
