From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.0rc5 -> 11.0.0, enable on Darwin
Date: Mon, 12 Oct 2020 21:50:30 +0000
Message-ID: <99984.c707363689@nixpkgs.nixlore.dev>
In-Reply-To: <99984@nixpkgs.nixlore.dev>
References: <99984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99984#issuecomment-707363689
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieGoldeneEnte Maybe the `cmake` machinery now runs some tests that require `python3`. I [included Linux now](
https://github.com/NixOS/nixpkgs/pull/99984/commits/b0ebc8e820d55c3edb36126993577e0ca1009ece), let's see what OfBorg says.
