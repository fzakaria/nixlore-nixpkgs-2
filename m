From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsodium: feed c2hs dependency
Date: Tue, 25 Aug 2020 11:17:51 +0000
Message-ID: <96266.c679963461@nixpkgs.nixlore.dev>
In-Reply-To: <96266@nixpkgs.nixlore.dev>
References: <96266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96266#issuecomment-679963461
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason we need to do this is because the author neglected to include c2hs in build-tool-depends in the package uploaded to hackage. It's fixed in the git repo already, but this has not yet been published to hackage yet.

Could you ask the author to upload a new release to Hackage?  That should help Haskellers who don't use nixpkgs as well.
