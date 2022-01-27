From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaverwps: enable parallel build
Date: Thu, 27 Jan 2022 12:50:03 +0000
Message-ID: <156976.c1023173374@nixpkgs.nixlore.dev>
In-Reply-To: <156976@nixpkgs.nixlore.dev>
References: <156976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156976#issuecomment-1023173374
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, I am new to parallelism in nix, so maybe I am missing something,
both my machines succeed after adding `enableParallelBuilding = true;` to the package definition

As for upstream ... the package is not maintained anymore
