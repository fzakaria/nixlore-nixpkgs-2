From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorboard: 2.11.0 -> 2.13.0
Date: Wed, 03 May 2023 08:27:04 +0000
Message-ID: <227957.c1532637954@nixpkgs.nixlore.dev>
In-Reply-To: <227957@nixpkgs.nixlore.dev>
References: <227957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227957#issuecomment-1532637954
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR now aims to update both `tensorboard` **and** `tensorflow`.
I am not able to build `tensorflow` 2.12.0 succesfully so I might need the help of @abbradar and @SomeoneSerge.
The [AUR PKGBUILD](https://github.com/archlinux/svntogit-community/blob/packages/tensorflow/trunk/PKGBUILD) might help us on this...
