From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdadm is unconditionally installed, even when the boot.initrd.services.swraid.enable is set to false
Date: Fri, 22 Sep 2023 04:11:33 +0000
Message-ID: <215642.c1730775785@nixpkgs.nixlore.dev>
In-Reply-To: <215642@nixpkgs.nixlore.dev>
References: <215642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215642#issuecomment-1730775785
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed by #183314, closing now.
