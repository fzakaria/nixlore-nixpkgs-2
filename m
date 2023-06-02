From: "hitsmaxft" <hitsmaxft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antidote: init at 1.8.6
Date: Fri, 02 Jun 2023 08:13:37 +0000
Message-ID: <234462.c1573337616@nixpkgs.nixlore.dev>
In-Reply-To: <234462@nixpkgs.nixlore.dev>
References: <234462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234462#issuecomment-1573337616
X-GitHub-Login: hitsmaxft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eval is broken because of that.

`nix-build $(pwd) -A antidote --show-trace ` is ok, how to reproduce it locally
