From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmaster: init at 1.0.0
Date: Tue, 10 Jan 2023 14:45:04 +0000
Message-ID: <203020.c1377386219@nixpkgs.nixlore.dev>
In-Reply-To: <203020@nixpkgs.nixlore.dev>
References: <203020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203020#issuecomment-1377386219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't post PRs every week on discourse.

> I guess so, does this package work correctly on a non-NixOS system?

I doubt that the package just works on NixOS. It needs to be tested and if it broken we should wrap it in an fhs or come up with something different.
