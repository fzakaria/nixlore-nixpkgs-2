From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tremor location fix
Date: Mon, 15 Jun 2020 16:20:31 +0000
Message-ID: <90464.r430799452@nixpkgs.nixlore.dev>
In-Reply-To: <90464@nixpkgs.nixlore.dev>
References: <90464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90464#pullrequestreview-430799452
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your first PR! :tada: 

As the repository for `Tremor` is now hosted on gitlab, I think it would be preferable to use `fetchFromGitLab` instead of the generic `fetchgit`. Do you feel up for changing that?

Also, when you're done: Please squash your commits into one, with a commit message matching [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
