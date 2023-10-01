From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: Fix heap buffer overflow in vp8 encoder
Date: Sun, 01 Oct 2023 16:14:31 +0000
Message-ID: <257941.c1742127907@nixpkgs.nixlore.dev>
In-Reply-To: <257941@nixpkgs.nixlore.dev>
References: <257941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257941#issuecomment-1742127907
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took a while unfortunately, but I believe this fix is now contained in all supported channels (including stable; and including the corresponding `chromium` update if I looked right).
