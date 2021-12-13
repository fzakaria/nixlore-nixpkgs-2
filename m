From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsPackages.elpy won't build
Date: Mon, 13 Dec 2021 20:13:41 +0000
Message-ID: <150568.c992849674@nixpkgs.nixlore.dev>
In-Reply-To: <150568@nixpkgs.nixlore.dev>
References: <150568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150568#issuecomment-992849674
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't know for sure.

From the log you provided, it looks like some weird filesystem permissions issue. It sometimes happened to me when I used to hack /nix/store manually (yes, I live dangerously and most of time I don´t know what I'm doing).
