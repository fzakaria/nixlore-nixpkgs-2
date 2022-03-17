From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Thu, 17 Mar 2022 02:49:04 +0000
Message-ID: <155517.c1069980836@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1069980836
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be best to revert this PR, but to find a better solution for the original problem: Documenting that the attribute name doesn't have any semantics, it's purely for naming purposes.
