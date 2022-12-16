From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 4.16 -> 4.18
Date: Fri, 16 Dec 2022 23:50:05 +0000
Message-ID: <206449.c1355841009@nixpkgs.nixlore.dev>
In-Reply-To: <206449@nixpkgs.nixlore.dev>
References: <206449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206449#issuecomment-1355841009
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's wait until the following two patches got merged. The 202203 ACPICA release has a regression and shouldn't be used.

https://review.coreboot.org/c/coreboot/+/70856
https://review.coreboot.org/c/coreboot/+/70857
