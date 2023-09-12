From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: add darwin support
Date: Tue, 12 Sep 2023 18:58:39 +0000
Message-ID: <254788.c1716260178@nixpkgs.nixlore.dev>
In-Reply-To: <254788@nixpkgs.nixlore.dev>
References: <254788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254788#issuecomment-1716260178
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, thanks for the PR! Unfortunately I think I have to suggest rewriting it entirely because it goes against multiple Nixpkgs good practices in its current form. I'd suggest taking a look at other platform-agnostic derivations like https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/networking/openconnect/common.nix first. Also, if you have any questions, feel free to hit me up :) (my Matrix address is in my bio)

Thanks so much for the feedback. I'll give this a second attempt!
