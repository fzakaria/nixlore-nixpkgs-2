From: "TristanCacqueray" <TristanCacqueray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak bloodhound
Date: Sat, 09 Apr 2022 11:20:03 +0000
Message-ID: <167957.c1093928694@nixpkgs.nixlore.dev>
In-Reply-To: <167957@nixpkgs.nixlore.dev>
References: <167957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167957#issuecomment-1093928694
X-GitHub-Login: TristanCacqueray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh thanks, thus I built using dontCheck. I see that this is not exclusive to broken package, so can we just drop the change in configuration-common.nix?
