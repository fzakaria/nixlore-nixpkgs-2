From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flood: repackage using buildNpmPackage; flood: 4.7.0 -> unstable-2023-06-03
Date: Wed, 26 Jul 2023 15:53:31 +0000
Message-ID: <245435.r1548091512@nixpkgs.nixlore.dev>
In-Reply-To: <245435@nixpkgs.nixlore.dev>
References: <245435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245435#pullrequestreview-1548091512
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Pinging @winterqt here, I got the `default.nix` file directly from the [documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md?rgh-link-date=2023-07-25T20%3A14%3A35Z#buildnpmpackage-javascript-buildnpmpackage) and I imagine the only reason this was not done before is because @winterqt didn't realize we already had this packaged in Nixpkgs.

I just keep forgetting to actually upstream this (I use a version of this in my own configuration).

This was the first package I successfully packaged with this tooling once I wrote it, and has been the de-facto package for testing v2 lockfiles, heh.

~~Given this, I'd appreciate a `Co-authored-by: Winter <winter@winter.cafe>` if you have to push this again to fix the comments above, but I'm not too worried about it.~~

Thank you for the PR!
