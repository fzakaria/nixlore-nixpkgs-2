From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: Add label plugin and a font to the initrd
Date: Thu, 01 Oct 2020 08:30:13 +0000
Message-ID: <99011.c701979000@nixpkgs.nixlore.dev>
In-Reply-To: <99011@nixpkgs.nixlore.dev>
References: <99011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99011#issuecomment-701979000
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! This has been bugging me for literally years.

I wonder if the font should be controlled by some option. What determines the font that gets used during shutdown? Should we try and make sure it's the same one?
