From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Sun, 24 Oct 2021 22:57:32 +0000
Message-ID: <139354.c950410079@nixpkgs.nixlore.dev>
In-Reply-To: <139354@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#issuecomment-950410079
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfmoraes as much as I'm interested in seeing it merge, I really want @jonringer to sign off on the location of the GBM backend SO file, since it currently doesn't perfectly align with their open draft Mesa PR.

I've been meaning to boot into an Ubuntu usb to install the driver and see exactly what directories it uses to confirm my assumptions... but who wants to do that.
