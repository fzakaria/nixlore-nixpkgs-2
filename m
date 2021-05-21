From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib segfaults on Darwin when displaying a plot
Date: Fri, 21 May 2021 22:13:23 +0000
Message-ID: <123925.c846288553@nixpkgs.nixlore.dev>
In-Reply-To: <123925@nixpkgs.nixlore.dev>
References: <123925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123925#issuecomment-846288553
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing `nixpkgs-unstable` by `master` solves the issue, so it looks like this has been fixed already.
