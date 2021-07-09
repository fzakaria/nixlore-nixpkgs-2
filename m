From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Fri, 09 Jul 2021 12:59:09 +0000
Message-ID: <123765.c877168190@nixpkgs.nixlore.dev>
In-Reply-To: <123765@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#issuecomment-877168190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> make changes that are unrelated to their PR

I don't think it is unrelated. You changed that line and I had an idea to make it better. I don't always know how much time it would take and if the person that creates the PR wants to do it or not. If it takes a bigger restructure we can do it another time.

> raises the hurdle for contributions to nixpkgs and with that destroys one of its greatest qualities.

It is still very easy for people to get their PRs merged. You also did a bit of reformatting and refactoring here so the diff was bigger and I had more to look at and so more ideas for things.

If you are in a hurry to get something on your system an overlay is always the fastest option.

> If you feel strongly enough about a change it's much more advisable to open a separate PR instead of using other people as your text editor in the best case or requiring them to research the functionality and history of the code you want them to change to confirm what they're asked to author is correct in the worst case.

I am already doing that for many things. I am in the [top 50 contributers](https://github.com/NixOS/nixpkgs/graphs/contributors) when it is about changes but I can't touch everything and it keeps me from reviewing PRs.

---

Actually you introduced the code I am critiquing which means it is totally not unrelated.
