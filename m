From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.6.0 -> 1.7.0
Date: Mon, 16 May 2022 15:49:58 +0000
Message-ID: <173277.c1127841536@nixpkgs.nixlore.dev>
In-Reply-To: <173277@nixpkgs.nixlore.dev>
References: <173277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173277#issuecomment-1127841536
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since one of resholve's passthru tests uses bats, I also locally confirmed this (on x86_64-linux and x86_64-darwin) with `nix-build -A resholve.tests`.
