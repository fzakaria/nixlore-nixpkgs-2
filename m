From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 16.1.3 -> 16.3.0
Date: Thu, 27 Jul 2023 12:59:04 +0000
Message-ID: <245517.c1653573971@nixpkgs.nixlore.dev>
In-Reply-To: <245517@nixpkgs.nixlore.dev>
References: <245517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245517#issuecomment-1653573971
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cherry-picked to a release-23.05 branch and deployed for manual testing. Turns out, the `gitlab-db-config.service` keeps failing on my end and it has been [reported to gitlab already](https://gitlab.com/gitlab-org/gitlab/-/issues/419593).

Interesting. I didn't see that, when upgrading.

I also saw the rust thing, but thought that would be a future me/us problem :grimacing:
