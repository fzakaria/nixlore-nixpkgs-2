From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyjson5: remove duplicate package, python310Packages.json5: 0.9.6 -> 0.9.9
Date: Sun, 28 Aug 2022 13:42:48 +0000
Message-ID: <188601.c1229459861@nixpkgs.nixlore.dev>
In-Reply-To: <188601@nixpkgs.nixlore.dev>
References: <188601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188601#issuecomment-1229459861
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `throw` probably belongs in `python-aliases.nix`.

@risicle Thanks for the review.
I moved the `throw` to `python-aliases.nix`
