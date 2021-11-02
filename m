From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.zfs is broken
Date: Tue, 02 Nov 2021 20:53:11 +0000
Message-ID: <143872.c958157887@nixpkgs.nixlore.dev>
In-Reply-To: <143872@nixpkgs.nixlore.dev>
References: <143872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143872#issuecomment-958157887
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix was for the kernel part. The userspace part with the same error as liburing isn't even diagnosed yet AFAIK.
