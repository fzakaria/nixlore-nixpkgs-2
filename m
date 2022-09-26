From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotierone fails to build
Date: Mon, 26 Sep 2022 13:51:19 +0000
Message-ID: <192056.c1258074991@nixpkgs.nixlore.dev>
In-Reply-To: <192056@nixpkgs.nixlore.dev>
References: <192056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192056#issuecomment-1258074991
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I can reproduce as well. It looks like upstream is blocked on https://github.com/mikkyang/rust-jwt/pull/86 before they can upgrade on their side.
