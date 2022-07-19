From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: build julia_17-bin on aarch64-darwin
Date: Tue, 19 Jul 2022 06:13:12 +0000
Message-ID: <181772.c1188640461@nixpkgs.nixlore.dev>
In-Reply-To: <181772@nixpkgs.nixlore.dev>
References: <181772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181772#issuecomment-1188640461
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun 17 Jul 2022, Patrick Stevens wrote:
> 
> I'm about to go on a week of holiday and won't have time to get back to this until afterwards.

No worries, enjoy your time off!

> I'm still chasing down a few failing tests locally, so this PR is very much not ready to go in; and there's a chance that I'll never get it working, given the lack of upstream support. I was a bit wary of adding the x86-64 target because I haven't tested that. Thanks for the comments though, I'll make sure to address them before un-Drafting this PR.

All fine, do know that there is usually ample support to find over on the Julia Slack. Do not “suffer” alone with test failures, as I know it can be one heck of a challenge to find the root causes.

> The only reason I'm doing this is because I wanted to play around a bit with Julia without polluting my machine - I mostly expect to abandon Julia within a week or so! So I'm happy to be a maintainer if my maintenance is allowed to take the form "spend ten minutes trying to fix, and then mark as broken forever", but don't want to commit to anything more.

If you end up with a working patch I am sure others will step up. No need to worry about this for now I suppose. I was under the impression that a merge was more imminent.
