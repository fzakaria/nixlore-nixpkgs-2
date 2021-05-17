From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RX 6700 XT not supported by amdgpu driver
Date: Mon, 17 May 2021 15:09:46 +0000
Message-ID: <122776.c842403791@nixpkgs.nixlore.dev>
In-Reply-To: <122776@nixpkgs.nixlore.dev>
References: <122776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122776#issuecomment-842403791
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, then it's perhaps unfortunate that those won't make it to 21.05.  Perhaps some reliable override will be found (again), allowing to switch mesa versions more easily.  (or maybe the overriding is only broken in some special cases including `sway`)
