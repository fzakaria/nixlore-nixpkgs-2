From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sat, 13 Aug 2022 20:02:53 +0000
Message-ID: <186484.r1071992544@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#pullrequestreview-1071992544
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty cool! There's already a large collection of patches in the Ports/ directory of serenity, with xexxa's cool https://ports.serenityos.net/ that organizes the [AvailablePorts](https://github.com/SerenityOS/serenity/blob/master/Ports/AvailablePorts.md) by category. 

Your question about SDL2 in the description makes me wonder how Nix would want to pick up or reproduce our existing patches.
