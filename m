From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glib: fix tests
Date: Sat, 03 Sep 2022 20:58:10 +0000
Message-ID: <188202.c1236197585@nixpkgs.nixlore.dev>
In-Reply-To: <188202@nixpkgs.nixlore.dev>
References: <188202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188202#issuecomment-1236197585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what you mean, but my goal here is just to make it possible to run the tests at all, not to make them all pass.

They don't need to pass all but we should disable the 3 tests in total that fail on other platforms.
