From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-channel --update nixos removes nixos-20.09 channel
Date: Mon, 05 Oct 2020 18:26:03 +0000
Message-ID: <99552.c703807859@nixpkgs.nixlore.dev>
In-Reply-To: <99552@nixpkgs.nixlore.dev>
References: <99552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99552#issuecomment-703807859
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will be an issue with users that start to use 20.09? I think we should for sure block on it. Though, if we move it to `nix` it won't be in the project. It should probably a an org wide project.
