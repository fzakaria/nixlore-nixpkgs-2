From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation.oci-containers: Use podman as the default backend
Date: Tue, 03 May 2022 10:12:53 +0000
Message-ID: <170650.c1115938821@nixpkgs.nixlore.dev>
In-Reply-To: <170650@nixpkgs.nixlore.dev>
References: <170650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170650#issuecomment-1115938821
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably want to make `podman` a channel blocker now like `docker`. https://github.com/NixOS/nixpkgs/pull/171381
