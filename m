From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistune_0_8: mark `knownVulnerabilities` for CVE-2022-34749
Date: Thu, 11 Aug 2022 13:05:03 +0000
Message-ID: <184209.c1211962761@nixpkgs.nixlore.dev>
In-Reply-To: <184209@nixpkgs.nixlore.dev>
References: <184209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184209#issuecomment-1211962761
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we also remove `mistune_0_8` after merging this? Multiple versions of a single package aren't allowed within `pythonPackages` anyway.
cc @KAction
