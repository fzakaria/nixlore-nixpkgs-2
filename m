From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.boogie: 2.4.1 -> 2.15.7
Date: Wed, 03 Aug 2022 09:03:05 +0000
Message-ID: <184021.r1059951828@nixpkgs.nixlore.dev>
In-Reply-To: <184021@nixpkgs.nixlore.dev>
References: <184021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184021#pullrequestreview-1059951828
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for the changes.

It's a bit sad that we have to keep an old Boogie for an old Dafny, 
But Dafny build system uses custom msbuild commands to call gradle (no less!) somewhere.

Reviewed-by: layus <layus@users.noreply.github.com>
