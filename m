From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa doesn't cross-compile anymore
Date: Fri, 17 Sep 2021 15:09:00 +0000
Message-ID: <136926.c921873223@nixpkgs.nixlore.dev>
In-Reply-To: <136926@nixpkgs.nixlore.dev>
References: <136926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136926#issuecomment-921873223
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment from @Ericson2314 + adding llvmPackages.llvm to nativeBuildInputs seems to work (at least to make meson happy). Now building...

Edit: It built!
