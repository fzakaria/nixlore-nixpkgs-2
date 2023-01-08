From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtwebkit: Mark known vulnerable
Date: Sun, 08 Jan 2023 10:20:12 +0000
Message-ID: <201028.c1374790751@nixpkgs.nixlore.dev>
In-Reply-To: <201028@nixpkgs.nixlore.dev>
References: <201028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201028#issuecomment-1374790751
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahah thanks, I come up to the same conclusion using `nix-locate`, so I guess `full` should not be used anymore? Should'nt we provide a `full`-like for quick development? Also, what's the difference between qtbas of `qtdeclarative`?
