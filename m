From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: update misleading checkPhase
Date: Sun, 28 Aug 2022 22:00:50 +0000
Message-ID: <188522.c1229562633@nixpkgs.nixlore.dev>
In-Reply-To: <188522@nixpkgs.nixlore.dev>
References: <188522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188522#issuecomment-1229562633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR is a mass rebuild but should have no effect on packages, hence merging should probably be deferred until the next mass rebuild of R packages.

ofborg does not reflect this.

Also aren't r-packages rebuild everytime staging-next is merged? So why not target staging?
