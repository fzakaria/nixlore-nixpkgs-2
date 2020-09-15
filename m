From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: Remove version 0.7 and 1.1
Date: Tue, 15 Sep 2020 10:40:01 +0000
Message-ID: <93333.c692631492@nixpkgs.nixlore.dev>
In-Reply-To: <93333@nixpkgs.nixlore.dev>
References: <93333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93333#issuecomment-692631492
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experimenting a more broad change to the situation at https://github.com/NixOS/nixpkgs/pull/98043 . There, only the derivations `julia_lts` and `julia` will be left, and hopefully they will build at some point, with most of our deps used instead of upstream's.
