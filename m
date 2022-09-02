From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glib: fix tests
Date: Fri, 02 Sep 2022 16:34:32 +0000
Message-ID: <188202.c1235702355@nixpkgs.nixlore.dev>
In-Reply-To: <188202@nixpkgs.nixlore.dev>
References: <188202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188202#issuecomment-1235702355
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some tests seem to only expected fail on x86_64-linux, not any other platform. Maybe ignore those on other platforms?

I'm not sure what you mean, but my goal here is just to make it possible to run the tests at all, not to make them all pass.
