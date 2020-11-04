From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8102BinaryMinimal: init
Date: Wed, 04 Nov 2020 09:00:19 +0000
Message-ID: <102614.c721602779@nixpkgs.nixlore.dev>
In-Reply-To: <102614@nixpkgs.nixlore.dev>
References: <102614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102614#issuecomment-721602779
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to have broken eval.

This was rebased on #102539 which wasn't ported to here. I've cherry-picked it directly to staging-next just now because ofborg fails anyway due to the old revision being bad.
