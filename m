From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.squeal-postgresql: fix build, add myself as maintainer
Date: Wed, 18 May 2022 05:09:51 +0000
Message-ID: <173163.c1129572537@nixpkgs.nixlore.dev>
In-Reply-To: <173163@nixpkgs.nixlore.dev>
References: <173163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173163#issuecomment-1129572537
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen I think you need to regenerate the packages after adding yourself as a maintainer.  But the package set has been regenerated in the meantime, so no action should be required from you for this now:

This PR https://github.com/NixOS/nixpkgs/pull/173328, contains https://github.com/NixOS/nixpkgs/pull/173328/commits/6e028bd63297a2e49305d42d67b7be4c69c59c99, which has made its way into https://github.com/NixOS/nixpkgs/pull/172982.
