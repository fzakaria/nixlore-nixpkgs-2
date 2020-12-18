From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Fri, 18 Dec 2020 07:21:12 +0000
Message-ID: <105439.c747917850@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-747917850
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, bazel [3.7.2](https://github.com/bazelbuild/bazel/releases/tag/3.7.2) has been released which fixes a single bug with `--run_under` invcation.

Do we want to merge this PR and do 3.7.2 later or should we aim for 3.7.2 to avoid rebuilds of dependent packages?
