From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: add openmp when building with clang
Date: Thu, 10 Sep 2020 19:34:18 +0000
Message-ID: <97630.c690670414@nixpkgs.nixlore.dev>
In-Reply-To: <97630@nixpkgs.nixlore.dev>
References: <97630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97630#issuecomment-690670414
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll probably find that it won't rebuild because it will evaluate down to exactly the same thing.
