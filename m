From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] pythonPackages.virtualenv: 20.2.1 -> 20.3.1
Date: Sun, 24 Jan 2021 10:47:45 +0000
Message-ID: <110474.c766326882@nixpkgs.nixlore.dev>
In-Reply-To: <110474@nixpkgs.nixlore.dev>
References: <110474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110474#issuecomment-766326882
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to avoid disabling `pytest-freezegun` on Python 2.7 by updating `python2Packages.freezegun`.
