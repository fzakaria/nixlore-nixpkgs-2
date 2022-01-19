From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: init at 1.12.6
Date: Wed, 19 Jan 2022 13:57:16 +0000
Message-ID: <155390.c1016490175@nixpkgs.nixlore.dev>
In-Reply-To: <155390@nixpkgs.nixlore.dev>
References: <155390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155390#issuecomment-1016490175
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebase onto python-unstable, force-push … and _at the same time_ change the target branch of this pull request to `python-unstable` in the upper right corner. If you succeed this will be a quiet change, if not you will likely ping a large number of people. smile

Ha, well, I did this:

```
gh pr edit -B python-unstable && git push -f
```

in an attempt to do both as simultaneous as possible 😅 .
