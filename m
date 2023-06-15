From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ev3dev2: fix build failure
Date: Thu, 15 Jun 2023 14:57:05 +0000
Message-ID: <237935.c1593232556@nixpkgs.nixlore.dev>
In-Reply-To: <237935@nixpkgs.nixlore.dev>
References: <237935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237935#issuecomment-1593232556
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll also take the opportunity to fix an early mistake I made and rename the package to be in line with the pypi release. Given it's currently broken in 23.05 there shouldn't be any backwards compatibility concerns.
