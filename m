From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.1.8-staging-2022-12-01_=E2=86=92?= =?utf-8?q?_2.1.8-staging-2023-01-10?=
Date: Wed, 18 Jan 2023 15:54:44 +0000
Message-ID: <207424.c1387300094@nixpkgs.nixlore.dev>
In-Reply-To: <207424@nixpkgs.nixlore.dev>
References: <207424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207424#issuecomment-1387300094
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's on the master branch, the one on the 2.1.8 branch doesnt: https://github.com/openzfs/zfs/blob/zfs-2.1.8-staging/META

I'm being a bit cautious about it because I'd rather not break my current setup, I saw that there's no commits referencing 6.1 and/or 6.2 support in master that aren't in the zfs-2.1.8-staging branch (the ones before the META commit), however I'd like some extra confirmation
