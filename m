From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant fails to build on NixOS x86_64
Date: Sat, 21 Jan 2023 20:48:56 +0000
Message-ID: <211153.c1399329856@nixpkgs.nixlore.dev>
In-Reply-To: <211153@nixpkgs.nixlore.dev>
References: <211153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211153#issuecomment-1399329856
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's this kernel bug, I suspect: https://utcc.utoronto.ca/~cks/space/blog/linux/KernelBindBugIn6016
