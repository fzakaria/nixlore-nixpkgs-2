From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Sat, 30 Aug 2025 12:53:49 +0000
Message-ID: <206467.c3239246108@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-3239246108
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to get some opinions on if we should add these ensure* options here in nixpkgs or if they should be kept downstream. Do they indeed fall into what we want the future of state management in Nix to be?

Given the experiences I had with ensure* in postgresql, I'm strongly opposed.
