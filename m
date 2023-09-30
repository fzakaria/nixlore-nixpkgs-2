From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: reenable pytest-xdist
Date: Sat, 30 Sep 2023 10:36:41 +0000
Message-ID: <258122.c1741736927@nixpkgs.nixlore.dev>
In-Reply-To: <258122@nixpkgs.nixlore.dev>
References: <258122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258122#issuecomment-1741736927
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > tests/x64_context_test.py s.......Fatal Python error: Segmentation fault
> 
> and
> 
> > tests/stax_test.py .....Fatal Python error: Segmentation fault
> 
> 😢

Interesting. Having seen those yet. Same hardware? I am also testing on AMD cpus.
