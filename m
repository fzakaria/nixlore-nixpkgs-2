From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] haskellPackages: ghc 8.10.4 -> 8.10.6
Date: Wed, 18 Aug 2021 00:09:46 +0000
Message-ID: <134317.c900712860@nixpkgs.nixlore.dev>
In-Reply-To: <134317@nixpkgs.nixlore.dev>
References: <134317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134317#issuecomment-900712860
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was one significant breakage in ghc-api-compat everything else seems fine. Since that breakage can hopefully be fixed by bumping hackage I will proceed to do so.
