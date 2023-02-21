From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jl: Use derivation from haskellPackages
Date: Tue, 21 Feb 2023 18:00:34 +0000
Message-ID: <176419.c1438891797@nixpkgs.nixlore.dev>
In-Reply-To: <176419@nixpkgs.nixlore.dev>
References: <176419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176419#issuecomment-1438891797
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old `jl` has the same derivation as the new `haskellPackages.jl` (same store path) so should be fine to merge
