From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: minor cleanup after review
Date: Wed, 10 Nov 2021 09:43:36 +0000
Message-ID: <144999.c964951798@nixpkgs.nixlore.dev>
In-Reply-To: <144999@nixpkgs.nixlore.dev>
References: <144999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144999#issuecomment-964951798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you do nix-collect-garbage the build cache should be removed.

Also you only need a GITHUB_TOKEN if you want to interact with GitHub or are rate limited.
