From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome-firmware:_3.34.0_=E2=86=92_42.1?=
Date: Thu, 14 Apr 2022 12:00:47 +0000
Message-ID: <168615.r942182517@nixpkgs.nixlore.dev>
In-Reply-To: <168615@nixpkgs.nixlore.dev>
References: <168615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168615#pullrequestreview-942182517
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works. I'm assuming one of the changes the software makes to my system wouldn't be persisted between rebuilds (something lvfs related) and should instead be configured in fwupd.

Reviewed-by: amaxine <amaxine@users.noreply.github.com>
