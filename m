From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xxHash derivation should include cmake support
Date: Sat, 15 Jan 2022 11:17:30 +0000
Message-ID: <155007.c1013664443@nixpkgs.nixlore.dev>
In-Reply-To: <155007@nixpkgs.nixlore.dev>
References: <155007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155007#issuecomment-1013664443
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @trofi thanks for the effort. I think it should be easy for them to add a new rule in the Makefile. Looking at https://github.com/microsoft/vcpkg/blob/master/ports/xxhash/vcpkg.json I think the unofficial cmake support is solid too.
