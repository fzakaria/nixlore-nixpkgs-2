From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytest-timeout: remove dependency on pytest-cov
Date: Thu, 29 Jun 2023 13:30:43 +0000
Message-ID: <240413.r1505303655@nixpkgs.nixlore.dev>
In-Reply-To: <240413@nixpkgs.nixlore.dev>
References: <240413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240413#pullrequestreview-1505303655
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest-cov is coming from https://github.com/pytest-dev/pytest-timeout/blob/2eb4f9c351425ff1401cebce8512fb80c0db9bc2/test_pytest_timeout.py#L79 not sure if it is still required.
