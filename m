From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.21 -> 0.3.23
Date: Fri, 26 Feb 2021 17:46:51 +0000
Message-ID: <114482.c786795658@nixpkgs.nixlore.dev>
In-Reply-To: <114482@nixpkgs.nixlore.dev>
References: <114482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114482#issuecomment-786795658
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jansol Building and diffing is all you need. We already have some consistency checks:

https://github.com/NixOS/nixpkgs/blob/3a2195b7501762b6f218aeb0b9090b4a22d82306/pkgs/development/libraries/pipewire/default.nix#L134-L143

https://github.com/NixOS/nixpkgs/blob/3a2195b7501762b6f218aeb0b9090b4a22d82306/pkgs/development/libraries/pipewire/test-paths.nix#L3-L23
