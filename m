From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-cases: 3.6.3 -> 3.6.4
Date: Sat, 25 Sep 2021 08:46:55 +0000
Message-ID: <138431.c927089781@nixpkgs.nixlore.dev>
In-Reply-To: <138431@nixpkgs.nixlore.dev>
References: <138431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138431#issuecomment-927089781
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any info on why home-assistant failed to build?

`APScheduler` was broken. I fixed that yesterday.
