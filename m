From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: unset _LIBCPP_USE_AVAILABILITY_APPLE
Date: Sat, 18 Dec 2021 16:17:04 +0000
Message-ID: <151151.c997225216@nixpkgs.nixlore.dev>
In-Reply-To: <151151@nixpkgs.nixlore.dev>
References: <151151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151151#issuecomment-997225216
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how bad these issues are.  Hydra isn't very busy now, but the current `staging-next` iteration has been running for relatively long time (over two weeks) and full `x86_64-darwin` rebuild would surely add at least several days.
