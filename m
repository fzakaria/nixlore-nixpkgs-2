From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] idevicerestore: Add darwin build support.
Date: Wed, 02 Dec 2020 20:07:53 +0000
Message-ID: <105722.c737466191@nixpkgs.nixlore.dev>
In-Reply-To: <105722@nixpkgs.nixlore.dev>
References: <105722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105722#issuecomment-737466191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed that I needed to whitelist a few libraries as well so I don't need the env var.
> I'll incorporate your changes and I'll try to do some reading if that has to go into a separate PR.

One PR for this fine but please put each package change into a separate commit so it could be easily backported.
