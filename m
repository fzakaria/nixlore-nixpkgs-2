From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoBuildHook: do not use when buildPhase is set
Date: Sun, 28 Feb 2021 15:35:29 +0000
Message-ID: <114669.c787471026@nixpkgs.nixlore.dev>
In-Reply-To: <114669@nixpkgs.nixlore.dev>
References: <114669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114669#issuecomment-787471026
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i.e I can just deliver those smaller fixes to master, and this can go through staging. But if @danieldk disagrees with what I just said than I would reconsider.

I fully agree. Merging this results in a lot of rebuilds.
