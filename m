From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twm: 0.1.1 -> 0.4.0
Date: Tue, 18 Apr 2023 17:07:16 +0000
Message-ID: <226794.c1513515856@nixpkgs.nixlore.dev>
In-Reply-To: <226794@nixpkgs.nixlore.dev>
References: <226794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226794#issuecomment-1513515856
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind what I said about `meta.platforms`, it defaults to `pkgs.rustc.meta.platforms`.
So unless it's different it doesn't need to be set.
