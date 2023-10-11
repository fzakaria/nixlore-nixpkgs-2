From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-5217 (libvpx heap buffer overflow) tracking
Date: Wed, 11 Oct 2023 19:18:09 +0000
Message-ID: <258048.c1758377500@nixpkgs.nixlore.dev>
In-Reply-To: <258048@nixpkgs.nixlore.dev>
References: <258048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258048#issuecomment-1758377500
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also should mullvad-vpn not be on the list? It was also found by the vendoring checker [https://clbin.com/haJzA](https://clbin.com/haJzA). It has an upstream release bundling a new Electron version.

And the pr updating it can be found here #260407
