From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/packagekit: fix test machine evaluation
Date: Tue, 20 Apr 2021 07:07:56 +0000
Message-ID: <119812.c823031134@nixpkgs.nixlore.dev>
In-Reply-To: <119812@nixpkgs.nixlore.dev>
References: <119812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119812#issuecomment-823031134
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn’t seem like ofborg can automatically figure out the test for a changed module (which is admittedly not trivial currently). Would be neat to have this in the future.

> On 20. Apr 2021, at 03:39, Peter Hoeg ***@***.***> wrote:
> 
> ﻿
> Good catch @sternenseemann. Not entirely sure what happened here.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or unsubscribe.
