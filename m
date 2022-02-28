From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ipyparallel: fix broken build
Date: Mon, 28 Feb 2022 13:04:16 +0000
Message-ID: <162146.r895056869@nixpkgs.nixlore.dev>
In-Reply-To: <162146@nixpkgs.nixlore.dev>
References: <162146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162146#pullrequestreview-895056869
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good catch, I did ignore the ipyparallel failure initially.

Result of `nixpkgs-review pr 162146` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python310Packages.ipyparallel
- python39Packages.ipyparallel
- python39Packages.pygmo

Reviewed-by: markuskowa <markuskowa@users.noreply.github.com>
