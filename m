From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.libglvnd: fails to build. libtool func__fatal_error command not found
Date: Wed, 02 Feb 2022 04:23:23 +0000
Message-ID: <157665.c1027564699@nixpkgs.nixlore.dev>
In-Reply-To: <157665@nixpkgs.nixlore.dev>
References: <157665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157665#issuecomment-1027564699
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply and the information!

Nevertheless, the libtool bug would probably influence all the reversely-dependent packages (static or not).
I'll take a look into other packages and file another issue if need be.
