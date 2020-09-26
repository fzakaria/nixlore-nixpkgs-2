From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freecad: 0.18.4 -> unstable-2020-09-25
Date: Sat, 26 Sep 2020 15:27:26 +0000
Message-ID: <98845.c699509946@nixpkgs.nixlore.dev>
In-Reply-To: <98845@nixpkgs.nixlore.dev>
References: <98845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98845#issuecomment-699509946
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fair warning, you're likely you be asked to squash these commits. The general rule is one commit per PR.
>
> I'm not sure where you got that from. Usually we have one commit per changed package (with a commit message like `<package name>: 1.0 -> 2.0` or `<package name>: init at 1.0` or `<package name>: <other change>`). Commits for multiple packages should _not_ be squashed together. Please also don't include merge commits in PRs if possible.

Thank you for the correction.  I don't know how I misread that.  Maybe I shouldn't be looking at PRs before midday? :-)

> I think there is a slight misunderstanding here. This PR updates FreeCAD to the latest master version _as of now_. This version will not change until we update it the next time, in a separate PR. It will not suddenly break if new commits are pushed to the FreeCAD repository.

Perfect!
