From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvtop: error while loading shared libraries: libsystemd.so.0: cannot open shared object file: No such file or directory
Date: Wed, 16 Nov 2022 21:36:29 +0000
Message-ID: <201340.c1317698822@nixpkgs.nixlore.dev>
In-Reply-To: <201340@nixpkgs.nixlore.dev>
References: <201340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201340#issuecomment-1317698822
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Hello

Thanks for reporting this issue, and sorry for breaking the nvtop package!

I made a pull-request to fix nvtop: https://github.com/NixOS/nixpkgs/pull/201557

What do you think about this fix?
