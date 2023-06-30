From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Large binaries in the dev output of the linux kernel
Date: Fri, 30 Jun 2023 18:45:26 +0000
Message-ID: <240765.c1615062565@nixpkgs.nixlore.dev>
In-Reply-To: <240765@nixpkgs.nixlore.dev>
References: <240765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240765#issuecomment-1615062565
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is the uncompressed kernel ELF file, probably also with DWARF debug info. This can be used to diagnose/debug various issues in the kernel.
