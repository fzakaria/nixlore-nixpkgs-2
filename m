From: "G3zz" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl: fix modules for compatibility with miniperl
Date: Wed, 07 Jun 2023 15:22:54 +0000
Message-ID: <225640.c1581052578@nixpkgs.nixlore.dev>
In-Reply-To: <225640@nixpkgs.nixlore.dev>
References: <225640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225640#issuecomment-1581052578
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased over master on my nixpkgs fork: https://github.com/G3zz/nixpkgs/commit/f5c7e6e55860a9d43d9d7eb8896e867122205bf4 
I am currently trying to cross-compile nixos on this branch to see if this fixes the issue I was getting with `File::Temp`
