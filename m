From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xorg.xorgserver: 1.18.4 -> 1.20.14 on Darwin (still broken)
Date: Thu, 22 Dec 2022 09:10:11 +0000
Message-ID: <207167.c1362590253@nixpkgs.nixlore.dev>
In-Reply-To: <207167@nixpkgs.nixlore.dev>
References: <207167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207167#issuecomment-1362590253
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not remove the `(abiCompat == "1.18")` branch at least?
