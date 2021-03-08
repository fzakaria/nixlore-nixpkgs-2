From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aiohttp: disable failing tests; pythonPackages.urllib3: disable flaky test
Date: Mon, 08 Mar 2021 18:25:52 +0000
Message-ID: <115375.c792972401@nixpkgs.nixlore.dev>
In-Reply-To: <115375@nixpkgs.nixlore.dev>
References: <115375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115375#issuecomment-792972401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it uses pytest 6.1 for now since [b1d8335](https://github.com/NixOS/nixpkgs/commit/b1d8335904dbdee98696a3094e1d918f40a40367)

Going to test build this and if this is enough to fix the tests I am happy. My other PRs from yesterday are all blocked because of aiohttp.
