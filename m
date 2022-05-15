From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sony-headphones-client: patch gcc-20 support
Date: Sun, 15 May 2022 13:20:16 +0000
Message-ID: <173133.c1126940914@nixpkgs.nixlore.dev>
In-Reply-To: <173133@nixpkgs.nixlore.dev>
References: <173133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173133#issuecomment-1126940914
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails to build on aarch64. Consider doing something like I did in my PR or just marking aarch64-linux broken.

https://logs.nix.ci/?key=nixos/nixpkgs.173133&attempt_id=8492a911-74f7-498a-8ece-4f798823b9bc
