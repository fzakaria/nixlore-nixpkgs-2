From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Tue, 27 Sep 2022 20:52:23 +0000
Message-ID: <188389.c1260038552@nixpkgs.nixlore.dev>
In-Reply-To: <188389@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#issuecomment-1260038552
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer `irmin` fix was made as a separate PR because it is already a fairly large PR for review. And `irmin` is changing 19 files. I have mostly reviewed the git PR today exception being `irmin`. In case you cherry-pick irmin to another PR, we can finish `git` PR first.
