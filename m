From: "troydm" <troydm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03: Kernelmodule `rtl8192eu` causes kernel panics during boot when using 5.x kernel
Date: Mon, 17 Aug 2020 18:08:12 +0000
Message-ID: <95448.c675030987@nixpkgs.nixlore.dev>
In-Reply-To: <95448@nixpkgs.nixlore.dev>
References: <95448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95448#issuecomment-675030987
X-GitHub-Login: troydm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt your PR seems okey, could you add bc as build input just as in my PR as it's used during build process, after that you can merge your PR and I'll close mine as it has older hashes
