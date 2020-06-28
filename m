From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Sun, 28 Jun 2020 15:43:14 +0000
Message-ID: <91634.c650783252@nixpkgs.nixlore.dev>
In-Reply-To: <91634@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#issuecomment-650783252
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it matters for new packages but here's the closure size:

❯ nix path-info -S -h /nix/store/fkfi4ainw1iq49zp2jgpmmd0dyqrhixd-nxpmicro-mfgtools-1.3.191
/nix/store/fkfi4ainw1iq49zp2jgpmmd0dyqrhixd-nxpmicro-mfgtools-1.3.191	  47.5M
