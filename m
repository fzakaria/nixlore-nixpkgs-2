From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xen does not build on EFI systems, deprecated checks being performed
Date: Fri, 05 Jul 2024 01:03:03 +0000
Message-ID: <127404.c2209740705@nixpkgs.nixlore.dev>
In-Reply-To: <127404@nixpkgs.nixlore.dev>
References: <127404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127404#issuecomment-2209740705
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xen now works on EFI. Required compilation changes to xen.efi and a custom boot builder script. #324693
