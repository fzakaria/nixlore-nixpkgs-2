From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Sun, 05 Jul 2020 09:53:03 +0000
Message-ID: <91504.c653866961@nixpkgs.nixlore.dev>
In-Reply-To: <91504@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#issuecomment-653866961
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you rebase (`git rebase -i master`, `git push -f`) the branch so that there is only the relevant commit and no useless merges?

I finally managed to get the commit history down to one commit but because I had an update merge in between, I triggered automatically a review request from all the maintainers who merged things into master. Sorry for that, I'll try to not do it again, I still struggle to squash things...
I think I found an easier way that seems to work for me: https://stackoverflow.com/a/53336320/5073290
