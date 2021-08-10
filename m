From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Tue, 10 Aug 2021 18:06:26 +0000
Message-ID: <132206.c896202715@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-896202715
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the module. So I think we are "code complete" here. I'll have access to a Tuxedo laptop in 2 weeks to test. If someone wants to check it out in the meantime, rebuild your NixOS with https://github.com/blitz/nixpkgs/tree/tuxedo-control-center and enable `hardware.tuxedo-control-center.enable = true;`
