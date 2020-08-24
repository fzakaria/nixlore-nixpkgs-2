From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: Frequent segmentation faults in libappindicator
Date: Mon, 24 Aug 2020 11:12:03 +0000
Message-ID: <96063.c679064488@nixpkgs.nixlore.dev>
In-Reply-To: <96063@nixpkgs.nixlore.dev>
References: <96063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96063#issuecomment-679064488
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other sources report that things are fixed by installing an up-to-date libappindicator from Launchpad (they haven't put out a release in 8 years, but development has continued somewhat). Arch is now packaging revision 296 from bzr. I'm testing the latest version here: https://github.com/JJJollyjim/nixpkgs/tree/libappindicator-unstable
