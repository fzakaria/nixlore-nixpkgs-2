From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Thu, 14 Sep 2023 21:14:23 +0000
Message-ID: <245433.c1720161209@nixpkgs.nixlore.dev>
In-Reply-To: <245433@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#issuecomment-1720161209
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have (force-)pushed a new iteration based on @peterhoeg's patch (thank you). I tried to integrate all the feedback everyone has provided so far.

I am unable to test the Darwin-specific changes.

Note: Surprisingly the hash for the source code archive has changed since the last update. I believe [PR#3321](https://gitlab.com/OpenMW/openmw/-/merge_requests/3321) is responsible for the change. The `0.48.0` tag and source code archives seem to have been updated.
