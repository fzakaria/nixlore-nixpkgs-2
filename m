From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.10.5 -> 1.10.6
Date: Wed, 06 Sep 2023 05:32:07 +0000
Message-ID: <251377.c1707694148@nixpkgs.nixlore.dev>
In-Reply-To: <251377@nixpkgs.nixlore.dev>
References: <251377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251377#issuecomment-1707694148
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See #203918. There were some problems when building with `package-lock.json` from GitHub.

This is my idea: https://github.com/NixOS/nixpkgs/commit/0ed8b005507e15aa0e6a5361ebfe14f31159c271
Please fix the remaining errors and make a PR. It's not okay to vendor 5k lines of code per package.
