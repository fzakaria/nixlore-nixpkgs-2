From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espup: init at 0.4.1
Date: Mon, 31 Jul 2023 09:53:02 +0000
Message-ID: <246087.c1658047998@nixpkgs.nixlore.dev>
In-Reply-To: <246087@nixpkgs.nixlore.dev>
References: <246087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246087#issuecomment-1658047998
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I've addressed your comments, thanks! Is `rec` at the top level of package considered bad? I can replace it with `let ... in` but not sure what's more appropriate.
