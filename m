From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Kernel config wibbling
Date: Thu, 22 Jun 2023 19:13:49 +0000
Message-ID: <238751.c1603187244@nixpkgs.nixlore.dev>
In-Reply-To: <238751@nixpkgs.nixlore.dev>
References: <238751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238751#issuecomment-1603187244
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge broke config of some older kernels.  I tried the merge commit and its parent to confirm (on 5.10).  List: https://hydra.nixos.org/eval/1796896?filter=.kernel.&compare=1796824
