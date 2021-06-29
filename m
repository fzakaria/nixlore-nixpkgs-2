From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/periodic-merge: generalize from merge-staging
Date: Tue, 29 Jun 2021 02:59:01 +0000
Message-ID: <128300.c870191426@nixpkgs.nixlore.dev>
In-Reply-To: <128300@nixpkgs.nixlore.dev>
References: <128300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128300#issuecomment-870191426
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Making this run every 6 hours means that it will run 4 times a day. This means that people subscribed to these PRs could potentially get pinged an additional 4 times a day. This seems a little excessive, since these updates are mostly non-actionable and not interesting.

Maybe unsubbing from "Pull Request Pushes" helps?

![image](https://user-images.githubusercontent.com/131599/123730437-a4697200-d896-11eb-8131-27dc0a94464b.png)
