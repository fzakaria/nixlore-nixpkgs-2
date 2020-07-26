From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.termonad: Fix dependency on gi-vte
Date: Sun, 26 Jul 2020 12:26:28 +0000
Message-ID: <93798.c663981655@nixpkgs.nixlore.dev>
In-Reply-To: <93798@nixpkgs.nixlore.dev>
References: <93798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93798#issuecomment-663981655
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx for the hint @cdepillabout , I was very much wondering how too achieve something like that. I kinda wonder, if there would ever be a reason not to use overrideScope …

Also when I look at your changes I get reminded of how sad it is, that we don‘t have better syntax for function composition …
