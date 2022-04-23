From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snes9x: init at 1.61
Date: Sat, 23 Apr 2022 07:21:07 +0000
Message-ID: <169366.r950940157@nixpkgs.nixlore.dev>
In-Reply-To: <169366@nixpkgs.nixlore.dev>
References: <169366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169366#pullrequestreview-950940157
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Both packages work. That said, I think I would prefer those to be separate packages rather than one file full of `withGtk` checks (even if those projects do share a repository), but opinions may vary, so I would like to defer to someone's else opinion here.

Reviewed-by: sugar700 <sugar700@users.noreply.github.com>
