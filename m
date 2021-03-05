From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: enable security hardening flags
Date: Fri, 05 Mar 2021 01:07:10 +0000
Message-ID: <104091.c791067857@nixpkgs.nixlore.dev>
In-Reply-To: <104091@nixpkgs.nixlore.dev>
References: <104091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-791067857
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not seem to be that much of a problem. I am more concerned about how different CPUs will behave. Please read: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-765884693

@vcunat Someone cancelled a significant part of the https://hydra.nixos.org/jobset/nixpkgs/hardening-flags jobset which I need to test some CPU differences. Will you please restart them?
