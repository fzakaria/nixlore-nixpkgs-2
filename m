From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-cpuinfo: add sysctl to runtime dependencies
Date: Sat, 06 Mar 2021 01:58:36 +0000
Message-ID: <115220.c791837802@nixpkgs.nixlore.dev>
In-Reply-To: <115220@nixpkgs.nixlore.dev>
References: <115220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115220#issuecomment-791837802
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please retarget your change to staging-next.

What's the right way to do it? I can't use `/rebase` here and if I change the target branch, Github will try to pull all of the `staging` that isn't already in `staging-next` along with my commit.
