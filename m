From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baserow: unbreak the backend
Date: Fri, 23 Sep 2022 13:00:28 +0000
Message-ID: <188872.c1256181638@nixpkgs.nixlore.dev>
In-Reply-To: <188872@nixpkgs.nixlore.dev>
References: <188872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188872#issuecomment-1256181638
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build which comes up in nixpkgs-review every so often, because this package uses a huge number of dependencies. I think we should merge this now and I hope @onny will find some time to do the broad strokes mentioned in https://github.com/NixOS/nixpkgs/pull/188872#issuecomment-1234797980.
