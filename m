From: "drmrcol" <drmrcol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `emacsPackages.map` fails due to hash mismatch
Date: Fri, 25 Feb 2022 21:41:11 +0000
Message-ID: <161544.c1051291891@nixpkgs.nixlore.dev>
In-Reply-To: <161544@nixpkgs.nixlore.dev>
References: <161544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161544#issuecomment-1051291891
X-GitHub-Login: drmrcol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @AndersonTorres , I've read the documentation on backporting and saw your merged PR (https://github.com/NixOS/nixpkgs/pull/161886/files) to release-21.11 branch.

I looked for the mis-matching hash and was not able to find it. Do you think that I've missed it? Like I said, https://github.com/NixOS/nixpkgs/commit/1dc68f203cc0d495dcd271d973590511adb1aaa6 seems to be fixing the hash. Do you think that it somehow did not get into the PR?
