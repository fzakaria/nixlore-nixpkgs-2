From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: generate flake.nix alongside configuration.nix
Date: Wed, 31 Aug 2022 12:04:27 +0000
Message-ID: <189048.c1232846950@nixpkgs.nixlore.dev>
In-Reply-To: <189048@nixpkgs.nixlore.dev>
References: <189048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189048#issuecomment-1232846950
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree. We are stabilizing flakes, this is part of it.

The purpose of a feature flag is to be able to validate the feature in its wider context. Does this feature not need user testing?
Of course the flag can be enabled and ignored when flakes are ready for prime time.
