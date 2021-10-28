From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of GitHub's CODEOWNERS feature (and replace it)
Date: Thu, 28 Oct 2021 21:15:28 +0000
Message-ID: <143441.c954223513@nixpkgs.nixlore.dev>
In-Reply-To: <143441@nixpkgs.nixlore.dev>
References: <143441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143441#issuecomment-954223513
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  * Things like this easily happen when switching the target branch of a PR from `master` to `staging`

I think this is the most common cause, but it's possible to avoid if you are aware of it and know how to. If we document this properly in the contributors guide, and link to it when asking contributors to switch the target branch, we can probably avoid the vast majority of reviewer spam.
