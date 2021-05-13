From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable flaky tests
Date: Thu, 13 May 2021 18:08:24 +0000
Message-ID: <122716.r659166011@nixpkgs.nixlore.dev>
In-Reply-To: <122716@nixpkgs.nixlore.dev>
References: <122716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122716#pullrequestreview-659166011
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 122716 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  2 packages marked as broken and skipped:

- python38Packages.pytest-sanic
- python39Packages.pytest-sanic    13 packages built:

- dyndnsc
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.json-logging
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-testing
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.json-logging
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
