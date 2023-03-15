From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: segmentation fault (core dumped)
Date: Wed, 15 Mar 2023 17:02:57 +0000
Message-ID: <221346.c1470415847@nixpkgs.nixlore.dev>
In-Reply-To: <221346@nixpkgs.nixlore.dev>
References: <221346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221346#issuecomment-1470415847
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am definitely not the maintainer for this, but please just use QEMU/KVM. Third party hypervisors on Linux are basically never a good idea.
