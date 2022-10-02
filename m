From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnglab: init at 0.5.0
Date: Sun, 02 Oct 2022 20:32:10 +0000
Message-ID: <194082.c1264727321@nixpkgs.nixlore.dev>
In-Reply-To: <194082@nixpkgs.nixlore.dev>
References: <194082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194082#issuecomment-1264727321
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Certainly. I'm on aarch64-darwin. What's the best command to run? The one above tells me "Has to be executed from nixpkgs repository".

This should do the trick: `nix run github:dit7ya/nixpkgs/dnglab#dnglab`
