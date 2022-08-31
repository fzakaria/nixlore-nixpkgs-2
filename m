From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: generate flake.nix alongside configuration.nix
Date: Wed, 31 Aug 2022 12:14:06 +0000
Message-ID: <189048.c1232856899@nixpkgs.nixlore.dev>
In-Reply-To: <189048@nixpkgs.nixlore.dev>
References: <189048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189048#issuecomment-1232856899
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are stabilizing flakes

Do you have source for that? As I understand it, flakes are not stable not because they are not widely used yet but because we want freedom to modify their design until we are happy with it. Unless there has been a movement to stabilize the flakes from Nix (e.g. using RFC), I would consider external stabilization a counterproductive ossification.
