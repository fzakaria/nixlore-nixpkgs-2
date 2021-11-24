From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 5.15 breaks bcache caches, causing data loss.
Date: Wed, 24 Nov 2021 19:57:51 +0000
Message-ID: <146384.c978179501@nixpkgs.nixlore.dev>
In-Reply-To: <146384@nixpkgs.nixlore.dev>
References: <146384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146384#issuecomment-978179501
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do think all 5.15 kernels should be removed from nixos stable right now until this issue is fixed

They already were fixed with https://github.com/NixOS/nixpkgs/pull/146821 and the change is available on all supported channels.
