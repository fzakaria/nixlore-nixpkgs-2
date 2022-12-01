From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: generate flake.nix alongside configuration.nix
Date: Thu, 01 Dec 2022 14:18:59 +0000
Message-ID: <189048.c1333838036@nixpkgs.nixlore.dev>
In-Reply-To: <189048@nixpkgs.nixlore.dev>
References: <189048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189048#issuecomment-1333838036
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also in favor of having this behind a CLI flag, because moving it as a default would further damage end-users & contributors trust IMHO. (beyond the fact that I do not plan to use the feature and I would not want to `rm flake.nix` each time).
