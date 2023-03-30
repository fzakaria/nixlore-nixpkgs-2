From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk.withExtraComponents: fails due to missing libcrypt
Date: Thu, 30 Mar 2023 23:23:03 +0000
Message-ID: <223805.c1491088955@nixpkgs.nixlore.dev>
In-Reply-To: <223805@nixpkgs.nixlore.dev>
References: <223805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223805#issuecomment-1491088955
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can't be prior to https://github.com/NixOS/nixpkgs/pull/223615, you can see it numerically.

True... I must have been comparing his merge time with my opening time.

> If a PR has exactly the same patch as yours, and it does appear later, you can just close it and leave a link to your PR.

It requires manual tracking? I wish GH would flag you on opening a PR if you're changing lines on the same base branch as other open PRs.

> Anyway, the discussion is off-topic and deserves another issue or even an RFC.

Meh, sounds like the process is manual, for now.
