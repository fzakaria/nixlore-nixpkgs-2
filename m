From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] nextcloud25: init (non-breaking)
Date: Thu, 03 Nov 2022 09:35:53 +0000
Message-ID: <197514.c1301843330@nixpkgs.nixlore.dev>
In-Reply-To: <197514@nixpkgs.nixlore.dev>
References: <197514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197514#issuecomment-1301843330
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nothing serious, but something weird. I thought maybe it is just because I caught some inconsistent state between merging pull requests. No offense ment!

No offense from my side either!
Let me try to explain our misunderstanding: "which is a bit misleading" wasn't sufficiently clear to me, it sounded like something about the nature of the warning itself, that's why I was slightly confused because there's quite much context and documentation about how to upgrade Nextcloud.

Only after your third comment I realized that the warning itself had an error, sorry for that! Will file a PR today to fix that, that's indeed a bug.
