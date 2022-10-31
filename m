From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clutter: add darwin support
Date: Mon, 31 Oct 2022 23:29:47 +0000
Message-ID: <196849.r1162670415@nixpkgs.nixlore.dev>
In-Reply-To: <196849@nixpkgs.nixlore.dev>
References: <196849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196849#pullrequestreview-1162670415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split the changes for each package into its own commit. This makes it easier for ofborg to build the right packages, review the changes, later understand why changes where done to a particular package and maybe revert pieces of this if necessary.
