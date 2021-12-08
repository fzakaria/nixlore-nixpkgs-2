From: "jwoudenberg" <jwoudenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_5_15.system76-power: 1.1.18 -> 1.1.20
Date: Wed, 08 Dec 2021 10:01:49 +0000
Message-ID: <149075.r826233392@nixpkgs.nixlore.dev>
In-Reply-To: <149075@nixpkgs.nixlore.dev>
References: <149075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149075#pullrequestreview-826233392
X-GitHub-Login: jwoudenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good. I revieded the upstream changes, and built and ran the code on my system76 x86_64 box.

Because this release contains no breaking changes but does add support for new hardware, I added the backport label.

Reviewed-by: jwoudenberg <jwoudenberg@users.noreply.github.com>
