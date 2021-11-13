From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spectral-cube: upgrade and fix build
Date: Sat, 13 Nov 2021 20:42:35 +0000
Message-ID: <145774.c968133067@nixpkgs.nixlore.dev>
In-Reply-To: <145774@nixpkgs.nixlore.dev>
References: <145774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145774#issuecomment-968133067
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python38Packages.spectral_cube` fails to build on `x86_darwin` because of #145788.
