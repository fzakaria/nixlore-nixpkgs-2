From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qtwebkit 5.12 is broken
Date: Sat, 07 Aug 2021 19:31:48 +0000
Message-ID: <132208.c894697777@nixpkgs.nixlore.dev>
In-Reply-To: <132208@nixpkgs.nixlore.dev>
References: <132208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132208#issuecomment-894697777
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we need [this patch](https://src.fedoraproject.org/rpms/binutils/c/b6ef4610525f26edea77034d75844389a20aadbc?branch=f33) for `binutils`, or to update that package.
