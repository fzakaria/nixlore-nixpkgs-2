From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Thu, 22 Jan 2026 13:35:14 +0000
Message-ID: <171666.c3784453973@nixpkgs.nixlore.dev>
In-Reply-To: <171666@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#issuecomment-3784453973
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar  That PR has last been pushed to 2 years ago, it's heavily outdated.

It touched 191 files, I'm not sure pointing out each occurence is really an effective tracking mechanism on which changes are still needed. And it's also causing quite a bit of necrobump spam.

If you intend to salvage some of the changes from here, what about turning the list of files / changes into a TODO list as one long comment maybe, and then periodically update that list, and where applicable, linking to PRs applying this change?

In any case, this PR can't get merged as-in, so let's close it. It doesn't prevent us from taking parts from it in other PRs.
