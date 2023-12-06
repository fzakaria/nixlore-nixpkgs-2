From: "dritter" <dritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] josm: add update script
Date: Wed, 06 Dec 2023 22:24:35 +0000
Message-ID: <246258.c1843785865@nixpkgs.nixlore.dev>
In-Reply-To: <246258@nixpkgs.nixlore.dev>
References: <246258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246258#issuecomment-1843785865
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds my idea was that this package doesn't do very much, so it could be compatible with `nix-update`. If we could achieve this, there would be no need for the python update script at all.
Unfortunately, my capacity is very limted at the moment, so I am not pursuing this idea. I would be happy if anyone would pick this up (or to hear good reasons why we should keep the update script - and merge it).
