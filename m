From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosstool-ng: init at 1.25.0
Date: Mon, 31 Oct 2022 10:44:27 +0000
Message-ID: <198738.c1296906956@nixpkgs.nixlore.dev>
In-Reply-To: <198738@nixpkgs.nixlore.dev>
References: <198738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198738#issuecomment-1296906956
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jiegec: are you able to create a stdenv with a crosstool-ng generated toolchain? Or, perhaps a simpler first step, do you integrate the output (toolchain artifacts) of crosstool-ng into other Nix derivations?

Currently not, I am using crosstool-ng to build toolchain externally. I will try that.
