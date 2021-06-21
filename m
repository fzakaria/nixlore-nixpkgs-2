From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: fix some instances of packages not taken from buildPackages
Date: Mon, 21 Jun 2021 13:19:27 +0000
Message-ID: <127494.c865027275@nixpkgs.nixlore.dev>
In-Reply-To: <127494@nixpkgs.nixlore.dev>
References: <127494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127494#issuecomment-865027275
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any further comments on this?

To me this looks good as-is.

Although if you did have some `nix-build` invocation that only worked with these changes, I guess that would be more convincing.
