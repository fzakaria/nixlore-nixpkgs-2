From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Sat, 18 Sep 2021 14:16:59 +0000
Message-ID: <136340.c922282737@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-922282737
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are definitely right that zfsUnstable should have been updated to a commit from the staging branch rather than the master branch, but I do not see this as a compelling reason to completely revert this change. A version bump to the correct branch would have been appreciated better. I also got a bit annoyed by people barging in claiming that there are issues without elaborating or not even using ZFS.
