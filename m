From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox: Unable to compile VirtualBox kernel modules with kernel 5.10
Date: Tue, 29 Dec 2020 06:35:05 +0000
Message-ID: <107648.c751965993@nixpkgs.nixlore.dev>
In-Reply-To: <107648@nixpkgs.nixlore.dev>
References: <107648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107648#issuecomment-751965993
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, upstream seems pretty bad in keeping up to date with kernel updates. Assuming the patches circulating in the issue tracker don't break the build in older kernels, `fetchpatch`'ing them in nixpkgs before there's a release is fine. Can you send a PR?

I can try, will search how to first lol
