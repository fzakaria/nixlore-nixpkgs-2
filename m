From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_6_1.zfs: unreproducible kernel modules
Date: Sun, 14 May 2023 02:39:17 +0000
Message-ID: <223584.c1546792894@nixpkgs.nixlore.dev>
In-Reply-To: <223584@nixpkgs.nixlore.dev>
References: <223584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223584#issuecomment-1546792894
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have what I think is a fix in #231768. Please let me know if you still encounter unreproducibility with this patch applied -- in my (limited) testing this issue is fixed.
