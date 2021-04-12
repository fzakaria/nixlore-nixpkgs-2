From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kubernetes: extract module from nixpkgs into out-of-tree flake
Date: Mon, 12 Apr 2021 09:55:46 +0000
Message-ID: <115179.c817668969@nixpkgs.nixlore.dev>
In-Reply-To: <115179@nixpkgs.nixlore.dev>
References: <115179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115179#issuecomment-817668969
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anybody using the NixOS Kubernetes module? It doesn't seem to be fit for purpose in its current state.

Regardless of the flakes argument, there is value in using a 3rd-party repository to explore different designs. Having to keep back-compat inside of nixpkgs can become too constraining to find the right design.
