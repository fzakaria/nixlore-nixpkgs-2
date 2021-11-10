From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hercules-ci-*, cachix: nix: 2.3 -> 2.4
Date: Wed, 10 Nov 2021 17:02:49 +0000
Message-ID: <145383.c965549111@nixpkgs.nixlore.dev>
In-Reply-To: <145383@nixpkgs.nixlore.dev>
References: <145383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145383#issuecomment-965549111
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build hci cachix haskellPackages.hercules-ci-agent haskellPackages.hercules-ci-cli nix nixUnstable
