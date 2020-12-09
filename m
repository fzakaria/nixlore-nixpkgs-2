From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-github fails to install
Date: Wed, 09 Dec 2020 21:25:56 +0000
Message-ID: <106482.c742072997@nixpkgs.nixlore.dev>
In-Reply-To: <106482@nixpkgs.nixlore.dev>
References: <106482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106482#issuecomment-742072997
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @badly-drawn-wizards 

thank you for reporting.  This issue should already be addressed on the `master` branch. If you need a workaround until nixos-unstable updates, you can install the program from its own flake at https://github.com/seppeljordan/nix-prefetch-github .
