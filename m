From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: only set mainProgram if isExecutable
Date: Thu, 21 Jul 2022 06:21:53 +0000
Message-ID: <172094.r1045990453@nixpkgs.nixlore.dev>
In-Reply-To: <172094@nixpkgs.nixlore.dev>
References: <172094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172094#pullrequestreview-1045990453
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems reasonable to me, although I agree that it would be nice to have a comment right about the line that has changed in this PR explaining about the libraries-with-disabled-example-executables thing.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
