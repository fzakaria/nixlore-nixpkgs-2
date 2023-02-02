From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zram-generator: init at 1.1.2
Date: Thu, 02 Feb 2023 02:26:36 +0000
Message-ID: <210190.c1413061097@nixpkgs.nixlore.dev>
In-Reply-To: <210190@nixpkgs.nixlore.dev>
References: <210190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210190#issuecomment-1413061097
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My last thought: Do we need an update script, similar to the one in [`make-initrd-ng`](https://github.com/NixOS/nixpkgs/blob/22031d5ab84d3cfcf0a0772e25ef9fba7afa2d80/pkgs/build-support/kernel/make-initrd-ng-tool.nix#L10), to update that `Cargo.lock` file?
