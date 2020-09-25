From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skanlite: 2.0.1 -> 2.2.0
Date: Fri, 25 Sep 2020 21:57:14 +0000
Message-ID: <98750.c699175119@nixpkgs.nixlore.dev>
In-Reply-To: <98750@nixpkgs.nixlore.dev>
References: <98750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98750#issuecomment-699175119
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, merging to `master` isn't going to fix a problem in `release-20.09`. This is a fine PR for a general bump, but backporting it isn't going to help get `release-20.09` building again. Figuring out what fixed `skanlite` in `master` will, though.
