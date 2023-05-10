From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/rosetta: configure nix build sandbox to use rosetta
Date: Wed, 10 May 2023 20:20:26 +0000
Message-ID: <231140.c1542760417@nixpkgs.nixlore.dev>
In-Reply-To: <231140@nixpkgs.nixlore.dev>
References: <231140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231140#issuecomment-1542760417
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given this is not really automatable by test and the way to check is "build any nix derivation" I don't think there is a need to add any further testing code. I'm going to merge as is
