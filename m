From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pygments: 2.5.2 -> 2.6.1
Date: Mon, 08 Jun 2020 23:59:32 +0000
Message-ID: <89845.c640948848@nixpkgs.nixlore.dev>
In-Reply-To: <89845@nixpkgs.nixlore.dev>
References: <89845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89845#issuecomment-640948848
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pretty sure something major is being touched by this.

It's a dependency of sphnix, and a lot of packages use that to generate documentation.
