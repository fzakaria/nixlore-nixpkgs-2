From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avalonia-ilspy: fix copyDesktopItems use missing from initial review
Date: Fri, 12 Aug 2022 08:20:59 +0000
Message-ID: <185872.c1212855736@nixpkgs.nixlore.dev>
In-Reply-To: <185872@nixpkgs.nixlore.dev>
References: <185872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185872#issuecomment-1212855736
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should be able to just collapse the definition of the desktop item into the definition of the list, instead of needing an intermediate attribute.

Thank you for the suggestion - it worked excellently :) Having moved to implement it immediately and push the update, I am unsure how to address the "Changed requested" status other than the review request I followed up with immediately after.

I am guessing the persistence of this status only serves to further push the PR back in the queue?
