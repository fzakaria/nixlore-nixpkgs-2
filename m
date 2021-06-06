From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.reactive-banana: specify dependency versions
Date: Sun, 06 Jun 2021 12:11:31 +0000
Message-ID: <125893.c855389130@nixpkgs.nixlore.dev>
In-Reply-To: <125893@nixpkgs.nixlore.dev>
References: <125893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125893#issuecomment-855389130
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We generally mostly don‘t wait for the upstream fix. Some upstreams are very slow and we can just remove the override later.

We generally don‘t do squash merges but I am slightly uncertain as to why.
