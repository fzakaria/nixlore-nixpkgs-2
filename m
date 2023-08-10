From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinocchio: 2.6.19 -> 2.6.20
Date: Thu, 10 Aug 2023 18:06:53 +0000
Message-ID: <248118.c1673675962@nixpkgs.nixlore.dev>
In-Reply-To: <248118@nixpkgs.nixlore.dev>
References: <248118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248118#issuecomment-1673675962
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the tests are broken in all reverse dependencies of `python3xxPackages.pinocchio` on darwin. I'll look into what's going on and update the PR as soon as possible.
