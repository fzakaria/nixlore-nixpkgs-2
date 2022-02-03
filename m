From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: bump default 5.10 -> 5.15
Date: Thu, 03 Feb 2022 02:05:51 +0000
Message-ID: <152505.c1028534514@nixpkgs.nixlore.dev>
In-Reply-To: <152505@nixpkgs.nixlore.dev>
References: <152505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152505#issuecomment-1028534514
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost a month since this was reverted, upstream has closed the issue in favour of a PR that hasn't had any further activity.

Should we pick the patch to unblock this or do some other workaround like keeping the amazon image on 5.10 kernel?

I'm assuming that we want this done before it may interfere with the 22.05 release?
