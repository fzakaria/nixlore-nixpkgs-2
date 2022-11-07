From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump boot partition size on EFI tests
Date: Mon, 07 Nov 2022 11:15:09 +0000
Message-ID: <200004.c1305456324@nixpkgs.nixlore.dev>
In-Reply-To: <200004@nixpkgs.nixlore.dev>
References: <200004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200004#issuecomment-1305456324
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you know that it was related to the EFI boot partition size? Like, do we have /boot files larger than 60MiB in EFI? I have to warn that ofborg sometimes report no disk space left with unrelated reasons FWIW.
