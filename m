From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.pylsp-mypy: build fails
Date: Tue, 29 Nov 2022 13:13:55 +0000
Message-ID: <203459.c1330635942@nixpkgs.nixlore.dev>
In-Reply-To: <203459@nixpkgs.nixlore.dev>
References: <203459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203459#issuecomment-1330635942
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does that commit apply cleanly to the latest version if used as a patch? You can `fetchpatch` it into `patches` on the derivation if so
