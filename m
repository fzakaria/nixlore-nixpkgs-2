From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: 1.9.5 -> 1.9.14
Date: Sat, 26 Mar 2022 09:58:16 +0000
Message-ID: <165769.c1079653015@nixpkgs.nixlore.dev>
In-Reply-To: <165769@nixpkgs.nixlore.dev>
References: <165769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165769#issuecomment-1079653015
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good hint, I extracted it (and other stuff) to the let block.

The upstream project now has a tag for the release, but they tagged something that does compile but contains inconsistencies (see https://github.com/freeplane/freeplane/issues/274#issuecomment-1079651804). They tagged the wrong / a bad commit.
