From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-lint: 0.35.1 -> 0.42.0
Date: Wed, 02 Dec 2020 06:53:13 +0000
Message-ID: <105658.c737033271@nixpkgs.nixlore.dev>
In-Reply-To: <105658@nixpkgs.nixlore.dev>
References: <105658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105658#issuecomment-737033271
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does ofbog think this will cause such a large rebuild? Did I do something wrong?

It's the number of packages which directly or indirectly conusme this package
