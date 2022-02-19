From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sat, 19 Feb 2022 23:38:34 +0000
Message-ID: <160960.c1046124891@nixpkgs.nixlore.dev>
In-Reply-To: <160960@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#issuecomment-1046124891
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I for one definitely want to remain on the source built and nixpkgs pinned version of multimc. So `multimc` and `multimc-bin` are a good compromise imo.

The original source-built `multimc` package was removed a while ago in favor of `polymc`. I would recommend not using it anymore, since it is already fairly far behind the latest version and doesn't seem to be getting updated any more due to its replacement.
