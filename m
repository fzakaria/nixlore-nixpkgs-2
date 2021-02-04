From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacc: 1.02 -> 1.03
Date: Thu, 04 Feb 2021 10:54:03 +0000
Message-ID: <111888.c773218028@nixpkgs.nixlore.dev>
In-Reply-To: <111888@nixpkgs.nixlore.dev>
References: <111888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111888#issuecomment-773218028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I put it into postPatch at the time to avoid the config.mk fix interfering with custom patches I inherit in this package.

That is the usual way to go to avoid messing with upstream patches and I would prefer that, too.
