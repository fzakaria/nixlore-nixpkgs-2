From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong NVM checksum for I219-V ethernet controller
Date: Mon, 22 Sep 2025 05:09:17 +0000
Message-ID: <202067.c3316851139@nixpkgs.nixlore.dev>
In-Reply-To: <202067@nixpkgs.nixlore.dev>
References: <202067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202067#issuecomment-3316851139
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK found the BIOS file (2025-08-18), should be updated now (I cannot enter grub and BIOS interface now after the update, so apparently something changed...). The NVM dump is identical to the old one, so I don't think the issue is fixed from BIOS update.
