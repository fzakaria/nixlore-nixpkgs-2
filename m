From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Wed, 18 Jan 2023 09:32:40 +0000
Message-ID: <211341.c1386748421@nixpkgs.nixlore.dev>
In-Reply-To: <211341@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#issuecomment-1386748421
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds good to me. That said, I'd be curious to see if it works on Darwin… @NixOS/darwin-maintainers could someone check that? (PS: is it ok to ping you this way?)

`error: Package ‘alsa-lib-1.2.7.2’ in /nix/store/cad8sc7a3kiaq96mz5v35rmj5a405wqr-source/pkgs/os-specific/linux/alsa-project/alsa-lib/default.nix:36 is not supported on ‘x86_64-darwin’, refusing to evaluate.`
