From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: init at 1.7.6
Date: Fri, 17 Sep 2021 12:30:58 +0000
Message-ID: <127880.c921759850@nixpkgs.nixlore.dev>
In-Reply-To: <127880@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880#issuecomment-921759850
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm late to the party, but I separately made a derivation for pyscf (in NUR) a year ago, which runs the tests. Here it is if you're interested. Now that this is in-tree I'm considering dropping my derivation.
https://github.com/drewrisinger/nur-packages/blob/6f872a9bbd083f0f5d953eb8403c41df318f482e/pkgs/python-modules/pyscf/default.nix
