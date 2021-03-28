From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Sun, 28 Mar 2021 13:47:01 +0000
Message-ID: <117881.c808899472@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-808899472
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a part of that explixit numbering was that Julia has been enough of a moving target that sometimes moving from the freshly-unsupported version to the just-packaged-but-not-yet-fully version was quite a bit of a tradeoff, and depending on the use case different moments were optimal migration points for different users. Do you expect Julia packaging to be more stable going forward?

(expression code looks fine to me)
