From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bmake: 20210420 -> 20210621
Date: Fri, 25 Jun 2021 22:20:22 +0000
Message-ID: <128118.c868861404@nixpkgs.nixlore.dev>
In-Reply-To: <128118@nixpkgs.nixlore.dev>
References: <128118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128118#issuecomment-868861404
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liclac Any idea about [the bozohttpd failure on aarch64-linux](https://gist.github.com/cd2f0b694d6ee38cf5f8eae2e3f8d444)? Seems like it hasn't failed on Hydra [so far](https://hydra.nixos.org/job/nixpkgs/trunk/bozohttpd.aarch64-linux).

Wonder if this is a flaky test or a bmake-related problem.
