From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 5.2.0 -> 6.0.0; adopt; broaden platforms
Date: Sat, 01 May 2021 10:32:21 +0000
Message-ID: <121342.c830609231@nixpkgs.nixlore.dev>
In-Reply-To: <121342@nixpkgs.nixlore.dev>
References: <121342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121342#issuecomment-830609231
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the Xen failures are Xen failing to build, not Xen QEMU.  Xen QEMU builds fine with a fix applied for Xen that I'll PR seperately.
