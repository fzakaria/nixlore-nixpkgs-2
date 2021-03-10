From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pythonPackages.datadog: fix tests
Date: Wed, 10 Mar 2021 13:10:08 +0000
Message-ID: <114907.c795390127@nixpkgs.nixlore.dev>
In-Reply-To: <114907@nixpkgs.nixlore.dev>
References: <114907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114907#issuecomment-795390127
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke `nixops`

It didn't. `python2.pkgs.datadog` was broken before this change.
