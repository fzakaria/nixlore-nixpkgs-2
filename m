From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb3: 3.2.1 -> 3.2.2
Date: Fri, 29 Apr 2022 19:05:25 +0000
Message-ID: <170393.c1113635181@nixpkgs.nixlore.dev>
In-Reply-To: <170393@nixpkgs.nixlore.dev>
References: <170393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170393#issuecomment-1113635181
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The couchdb 3.x branch has now been updated to cease blocking aarch64 for spidermonkey_91, unfortunately that doesn't fix any 3.2.x minor releases, so there has been no change in aarch64 support with this release.
