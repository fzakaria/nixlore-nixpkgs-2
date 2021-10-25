From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Mon, 25 Oct 2021 02:23:41 +0000
Message-ID: <139354.c950470572@nixpkgs.nixlore.dev>
In-Reply-To: <139354@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#issuecomment-950470572
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tfmoraes as much as I'm interested in seeing it merge, I really want @jonringer to sign off on the location of the GBM backend SO file, since it currently doesn't perfectly align with their open draft Mesa PR.
> 
> I've been meaning to boot into an Ubuntu usb to install the driver and see exactly what directories it uses to confirm my assumptions... but who wants to do that.

I don't really have a good use case to test gbm backends, I will defer to you as it seems you have taken on the challenge. :)
