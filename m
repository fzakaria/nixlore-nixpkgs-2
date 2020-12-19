From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: fix bug introduced by #101142
Date: Sat, 19 Dec 2020 03:13:17 +0000
Message-ID: <106830.r555911414@nixpkgs.nixlore.dev>
In-Reply-To: <106830@nixpkgs.nixlore.dev>
References: <106830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106830#pullrequestreview-555911414
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Overall looks good, a comment on ldd to explain why we're ignoring that return would be helpful before committing but I'm approving since others are blocked on this review.

Reviewed-by: numinit <numinit@users.noreply.github.com>
