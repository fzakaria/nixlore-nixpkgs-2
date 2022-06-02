From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: fix cross-compilation and add test
Date: Thu, 02 Jun 2022 20:25:54 +0000
Message-ID: <175317.c1145308344@nixpkgs.nixlore.dev>
In-Reply-To: <175317@nixpkgs.nixlore.dev>
References: <175317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175317#issuecomment-1145308344
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that this works by applying it to the tip of this PR: https://github.com/NixOS/nixpkgs/pull/175998 and checking if the generated binary now is aarch64 again. All good!
