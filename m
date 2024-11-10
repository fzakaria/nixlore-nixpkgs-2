From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no linuxKernel.packages.linux_latest
Date: Sun, 10 Nov 2024 22:34:52 +0000
Message-ID: <260636.c2466965839@nixpkgs.nixlore.dev>
In-Reply-To: <260636@nixpkgs.nixlore.dev>
References: <260636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260636#issuecomment-2466965839
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely, whilst I didn't see it in the searchable list, a meta component did exist so I could just do `kernelPackages = pkgs.linuxPackages_latest;` in my config at the time. Is there a new recommended way to do it?
