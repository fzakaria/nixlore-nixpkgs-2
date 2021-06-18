From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xtensor-python: init at 0.25.1
Date: Fri, 18 Jun 2021 12:39:28 +0000
Message-ID: <124278.c864008667@nixpkgs.nixlore.dev>
In-Reply-To: <124278@nixpkgs.nixlore.dev>
References: <124278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124278#issuecomment-864008667
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. I thought I did handle the comments, but apparently I did not push the new versions…

I pushed an updated version, which removes the addition of `xtl` and `xtensor` since similar MR have already landed in master. This PR now only handles the `xtensor-python` package.
