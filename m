From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCSX2 GUI functions poorly on Sway
Date: Wed, 25 Nov 2020 09:36:25 +0000
Message-ID: <104850.c733588009@nixpkgs.nixlore.dev>
In-Reply-To: <104850@nixpkgs.nixlore.dev>
References: <104850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104850#issuecomment-733588009
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, my bad, thanks for pointing that out.

@ralsei I guess switching to the current version on master/unstable will resolve all your problems. Your version is still 32bit (`wrong ELF class: ELFCLASS64`) and using GTK2.
