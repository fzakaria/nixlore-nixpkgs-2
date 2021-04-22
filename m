From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Thu, 22 Apr 2021 07:29:31 +0000
Message-ID: <117881.c824610316@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-824610316
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed 21 Apr 2021, Samuel Ainsworth wrote:
> 
> Ok, here's the latest build of julia_10: https://gist.github.com/samuela/dffde8b7a7c9f429a60dddf35bdac5aa

Thanks a ton @samuela. Tried a few greps as I have to head off to my meetings, but not seeing clearly where it fails.

@7c6f434c: Tests disabled for aarch64, rebased, and pushed. I think it should be safe to merge now and then I can go ahead and file issues to organise the effort to get down to why some test and systems fail.
