From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: hostapd-2.9: 1 advisory [6.5]
Date: Tue, 06 Oct 2020 15:14:22 +0000
Message-ID: <99787.c704340970@nixpkgs.nixlore.dev>
In-Reply-To: <99787@nixpkgs.nixlore.dev>
References: <99787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99787#issuecomment-704340970
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

False positive, @mweinelt already patched this: https://github.com/NixOS/nixpkgs/blame/1901446a9694fa7e6697524fab852c46c0015d98/pkgs/os-specific/linux/hostapd/default.nix#L24
