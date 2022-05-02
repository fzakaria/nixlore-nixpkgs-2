From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation.oci-containers: Use podman as the default backend
Date: Mon, 02 May 2022 09:11:42 +0000
Message-ID: <170650.c1114648595@nixpkgs.nixlore.dev>
In-Reply-To: <170650@nixpkgs.nixlore.dev>
References: <170650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170650#issuecomment-1114648595
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, my objection is that the changelog entry doesn't make it clear that this depends on the stateVersion and won't change if people don't touch that.
