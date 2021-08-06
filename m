From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy: 1.20.3 -> 1.21.1
Date: Fri, 06 Aug 2021 20:56:43 +0000
Message-ID: <132754.c894514114@nixpkgs.nixlore.dev>
In-Reply-To: <132754@nixpkgs.nixlore.dev>
References: <132754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132754#issuecomment-894514114
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl nice! Is this something we want to conditionally set for clang only though? (p.s. fixes it for me, macos 10.15)

I had that thought, but it doesn't seem to be worth it to run into issues like this.
