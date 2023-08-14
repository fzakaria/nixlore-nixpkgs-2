From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop muxless nvidia card don't work with 2 displays on PRIME Offload
Date: Mon, 14 Aug 2023 08:05:20 +0000
Message-ID: <189378.c1676873319@nixpkgs.nixlore.dev>
In-Reply-To: <189378@nixpkgs.nixlore.dev>
References: <189378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189378#issuecomment-1676873319
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried again (X1 Extreme Gen4) and observed the same problem as others: 
- first call to xrandr works successfully and external screens show as expected
- second call crashes X
