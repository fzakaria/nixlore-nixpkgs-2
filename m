From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builds.sr.ht doesn't work
Date: Thu, 10 Jun 2021 17:42:35 +0000
Message-ID: <126111.c858830531@nixpkgs.nixlore.dev>
In-Reply-To: <126111@nixpkgs.nixlore.dev>
References: <126111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126111#issuecomment-858830531
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could bring the image.nix into Nixpkgs which should make it possible to build the config.

For the qemu image, that looks great, make a PR? I wanted to start working on supporting the full set of images (i've focused only on the NixOS one till now).
