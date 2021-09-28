From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] proj: 7.2.1 -> 8.1.1
Date: Tue, 28 Sep 2021 12:59:27 +0000
Message-ID: <138479.c929185319@nixpkgs.nixlore.dev>
In-Reply-To: <138479@nixpkgs.nixlore.dev>
References: <138479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138479#issuecomment-929185319
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sikmir I added all overrides necessary to make `qtlandkartegt` use to the exact same dependencies as before this PR to `all-packages.nix`. Actually, they are only the same modulo the removal of `preCheck` from the expression for `proj_7`. Please test whether everything works as expected.

Yes, it works for me. Thanks for keeping it unbroken!
