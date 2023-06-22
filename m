From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: make Crystal default target match Nix target platform
Date: Thu, 22 Jun 2023 18:39:22 +0000
Message-ID: <223901.c1603140808@nixpkgs.nixlore.dev>
In-Reply-To: <223901@nixpkgs.nixlore.dev>
References: <223901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223901#issuecomment-1603140808
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a good quick solution.
I believe this could be fixed in the Crystal compiler in a generic way, see https://github.com/crystal-lang/crystal/issues/13594
