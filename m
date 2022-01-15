From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.unittest2: only return null
Date: Sat, 15 Jan 2022 01:11:00 +0000
Message-ID: <154650.c1013569655@nixpkgs.nixlore.dev>
In-Reply-To: <154650@nixpkgs.nixlore.dev>
References: <154650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154650#issuecomment-1013569655
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This only rebuilds 128 packages. I think we can manage to fully remove it from those packages.

I think we can do this first. and create a python tracking issue or something for the more disciplined removal.
