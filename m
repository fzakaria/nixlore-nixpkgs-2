From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-prctl: disabled tests causing build failure
Date: Mon, 04 Jan 2021 05:25:41 +0000
Message-ID: <106875.c753763635@nixpkgs.nixlore.dev>
In-Reply-To: <106875@nixpkgs.nixlore.dev>
References: <106875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106875#issuecomment-753763635
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@catern `test_mpx` also started failing since https://github.com/NixOS/nixpkgs/pull/107783, so I added it as a disabled test.
