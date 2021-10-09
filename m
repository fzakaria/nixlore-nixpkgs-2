From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_78: use LLVM 12
Date: Sat, 09 Oct 2021 01:33:40 +0000
Message-ID: <141043.c939200702@nixpkgs.nixlore.dev>
In-Reply-To: <141043@nixpkgs.nixlore.dev>
References: <141043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141043#issuecomment-939200702
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns big if true. With that and the next libproxy release, we'd manage to largely get rid of spidermonkey.

If you get around to that for polkit, feel free to ping me for a review.

Edit, since only barely related: https://gitlab.freedesktop.org/polkit/polkit/-/merge_requests/97 is the relevant merge request for duktape support in polkit.
