From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.datatable: 0.10.1 -> 0.11.0, fix build
Date: Sun, 27 Sep 2020 15:28:50 +0000
Message-ID: <98688.r497085664@nixpkgs.nixlore.dev>
In-Reply-To: <98688@nixpkgs.nixlore.dev>
References: <98688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98688#pullrequestreview-497085664
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff LGTM minus potentially using ``pytestCheckHook``
* [x] Commits LGTM
* [x] Build in progress, only failure so far is ``python37Packages.cma`` which is broken on ``master``
