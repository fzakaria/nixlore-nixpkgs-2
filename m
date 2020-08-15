From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.termonad: Fix dependency on gi-vte
Date: Sat, 15 Aug 2020 03:04:52 +0000
Message-ID: <93798.c674339489@nixpkgs.nixlore.dev>
In-Reply-To: <93798@nixpkgs.nixlore.dev>
References: <93798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93798#issuecomment-674339489
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Thanks for the heads up!

I was basically using this PR as a playground for `overrideScope` (since I had never used it before), and as a way to figure out what bugs I needed to report to the upstream haskell-gi library.

I would like to get Termonad working again at some point before the branch off of 20.09!
