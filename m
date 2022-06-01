From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudatoolkit: cuda-memcheck broken
Date: Wed, 01 Jun 2022 20:39:50 +0000
Message-ID: <163739.c1144112534@nixpkgs.nixlore.dev>
In-Reply-To: <163739@nixpkgs.nixlore.dev>
References: <163739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163739#issuecomment-1144112534
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no longer seeing this issue since switching from the binary in `cudatoolkit` to the more recent `cudaPackages.cuda_memcheck`. I think this can probably be closed!
