From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinball: fix build error
Date: Tue, 25 May 2021 01:45:57 +0000
Message-ID: <124304.c847468564@nixpkgs.nixlore.dev>
In-Reply-To: <124304@nixpkgs.nixlore.dev>
References: <124304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124304#issuecomment-847468564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autoreconfHook already includes automake https://github.com/NixOS/nixpkgs/blob/c83536ebca78b481059c9f11920d86a5612d2919/pkgs/top-level/all-packages.nix#L144
