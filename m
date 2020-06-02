From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hlint: fix evaluation problems
Date: Tue, 02 Jun 2020 10:44:12 +0000
Message-ID: <89349.c637453888@nixpkgs.nixlore.dev>
In-Reply-To: <89349@nixpkgs.nixlore.dev>
References: <89349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89349#issuecomment-637453888
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build haskellPackages.hlint

@peti No problem.  I rebased the PR to take out the changes to `extra-packages`.

I had thought that you would prefer to have stuff like this in `extra-packages` so that it makes the weekly updates/merges you do easier (for packages that have frequent releases).
