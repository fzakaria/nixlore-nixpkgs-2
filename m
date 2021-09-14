From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Tue, 14 Sep 2021 02:13:15 +0000
Message-ID: <127790.c918736196@nixpkgs.nixlore.dev>
In-Reply-To: <127790@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#issuecomment-918736196
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bumped package set had a few conflicts with master, no PR at this stage.

I've been working on an experimental update bot that runs daily, so you can pull the *-packages.nix files out of my tree https://github.com/jbedo/nixpkgs/tree/R if you want to avoid all the downloading and hashing. I merged your BIOC improvements into that branch to make the auto-update more reliable and I look forward to having your changes in nixpkgs.
