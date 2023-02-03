From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iosevka: use buildNpmPackage
Date: Fri, 03 Feb 2023 13:11:19 +0000
Message-ID: <213481.c1415852130@nixpkgs.nixlore.dev>
In-Reply-To: <213481@nixpkgs.nixlore.dev>
References: <213481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213481#issuecomment-1415852130
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel *Please* check OfBorg statuses before merging, as then you'd be able to notice that the [Darwin build failed](https://github.com/NixOS/nixpkgs/pull/213481/checks?check_run_id=11017580080).

Additionally, you merged a merge commit into master... please don't do this, [prefer rebases](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages).
