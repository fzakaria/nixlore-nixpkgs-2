From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] kdeApplications: 20.04.3 -> 20.08.0
Date: Sun, 23 Aug 2020 16:00:31 +0000
Message-ID: <95893.c678791599@nixpkgs.nixlore.dev>
In-Reply-To: <95893@nixpkgs.nixlore.dev>
References: <95893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95893#issuecomment-678791599
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost there. There's a few already broken packages according to `nix-review` but we need #61077 for partitionmanager to compile as well. Otherwise good to go.
