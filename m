From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] haskellPackages: update stackage and hackage
Date: Tue, 24 Aug 2021 04:25:30 +0000
Message-ID: <135453.c904312936@nixpkgs.nixlore.dev>
In-Reply-To: <135453@nixpkgs.nixlore.dev>
References: <135453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135453#issuecomment-904312936
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `dhall-nix` bounds failure can be fixed by downgrading `dhall-nix` to version 1.1.21 until Stackage upgrades `dhall` to version 1.40.1
