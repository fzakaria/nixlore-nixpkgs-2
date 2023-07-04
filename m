From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytest-timeout: remove dependency on pytest-cov
Date: Tue, 04 Jul 2023 22:44:00 +0000
Message-ID: <240413.c1620803884@nixpkgs.nixlore.dev>
In-Reply-To: <240413@nixpkgs.nixlore.dev>
References: <240413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240413#issuecomment-1620803884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can skip that test and reduce a dependencies, too. Also we generally never add pytest-cov like pytestrunner or pytest-benchmark.
