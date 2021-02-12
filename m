From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.fixtures: fix build
Date: Fri, 12 Feb 2021 04:44:47 +0000
Message-ID: <112854.c777966974@nixpkgs.nixlore.dev>
In-Reply-To: <112854@nixpkgs.nixlore.dev>
References: <112854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112854#issuecomment-777966974
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we also apply the patch on all python versions to prevent bit rot?

`pythonAtLeast "3.9"` will do that.
