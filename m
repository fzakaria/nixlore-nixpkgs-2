From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Thu, 14 Oct 2021 07:37:54 +0000
Message-ID: <141451.c943094896@nixpkgs.nixlore.dev>
In-Reply-To: <141451@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#issuecomment-943094896
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work on the doubles, thanks!  I'm still hoping we can get some clarity on the flakes thing — setting it to the tier3 platforms only happened recently, and I'd like to understand why that was done (which required that list to be created in the first place) instead of the much simpler solution of platforms.all.
