From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: fix symlink unpacking issues on larger zips
Date: Fri, 15 Jul 2022 21:28:06 +0000
Message-ID: <181574.r1040819482@nixpkgs.nixlore.dev>
In-Reply-To: <181574@nixpkgs.nixlore.dev>
References: <181574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181574#pullrequestreview-1040819482
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The change looks good but please rebase it against `staging` branch.

I usually rebase a single patch locally against merge-base of `staging` and `master` and then force-push. I can do it for you if you are not comfortable with that.
