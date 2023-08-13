From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: init at 0.1.7
Date: Sun, 13 Aug 2023 16:52:08 +0000
Message-ID: <248581.c1676411128@nixpkgs.nixlore.dev>
In-Reply-To: <248581@nixpkgs.nixlore.dev>
References: <248581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248581#issuecomment-1676411128
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like /nix/store/85hlq7pk8nzapgl7fc3wicgbdqwcw1sc-veilid-0.1.7 still depends on /nix/store/cxiwpf1y5jih9i0yqfxghhpxnvfwzi56-veilid-0.1.7-lib which is 565.5 MiB.

Anyone knows a way to nix copy only the bins?
