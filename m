From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminator: 1.92 -> 2.1.0
Date: Wed, 14 Oct 2020 16:14:38 +0000
Message-ID: <100472.c708507771@nixpkgs.nixlore.dev>
In-Reply-To: <100472@nixpkgs.nixlore.dev>
References: <100472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100472#issuecomment-708507771
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try under nix-shell, yes, but I ran into a bunch of different errors - presumably related to not applying `wrapGAppsHook` (correctly) - and at that point I started hoping for an easy answer from an external source.

For clarity: I've been using the actual executable as a terminal and that is working fine so far, it's purely a test issue.

I will take another look later, but any input from other reviewers is welcome.
