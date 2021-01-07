From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix build error on nix-darwin
Date: Thu, 07 Jan 2021 04:03:22 +0000
Message-ID: <108637.c755868984@nixpkgs.nixlore.dev>
In-Reply-To: <108637@nixpkgs.nixlore.dev>
References: <108637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108637#issuecomment-755868984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this on latest master on darwin and got a cached version from hydra so it build successfully. I am not sure what nixos-darwin does here or where the breakage for you comes from. You maybe want to double check you are using the latest version and then reach out to nixos-darwin.
