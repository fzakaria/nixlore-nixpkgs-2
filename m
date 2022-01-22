From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove obsolete kernel version checks
Date: Sat, 22 Jan 2022 01:18:43 +0000
Message-ID: <156051.c1019004172@nixpkgs.nixlore.dev>
In-Reply-To: <156051@nixpkgs.nixlore.dev>
References: <156051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156051#issuecomment-1019004172
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tangentially related, but 4.4 is projected EOL Feb, 2022 according to https://www.kernel.org/category/releases.html, so we should probably also drop that soonish. That can obviously be done in a different PR though. Just mentioning it here, because there might be more checks that could be dropped then.
