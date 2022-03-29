From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dnspython: disable flaky tests on darwin
Date: Tue, 29 Mar 2022 19:30:28 +0000
Message-ID: <166297.c1082293646@nixpkgs.nixlore.dev>
In-Reply-To: <166297@nixpkgs.nixlore.dev>
References: <166297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166297#issuecomment-1082293646
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've come across a few more potentially problematic tests, looking through some other Hydra logs, going to push a change disabling those as well.
