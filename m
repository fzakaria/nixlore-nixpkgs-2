From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add isMachO helper function
Date: Fri, 17 Sep 2021 16:52:29 +0000
Message-ID: <133808.c921941334@nixpkgs.nixlore.dev>
In-Reply-To: <133808@nixpkgs.nixlore.dev>
References: <133808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133808#issuecomment-921941334
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't consider the current state to be permanent.  It seems to be a Nix bug primarily, so I'd expect this back after Nix is fixed, unless a better workaround is found in the meantime.  (e.g. similar bash code that doesn't trigger the bug)
