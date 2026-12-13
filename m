From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] scopebuddy: init at 1.5.1
Date: Sun, 13 Dec 2026 16:12:24 +0000
Message-ID: <601909.r6320828706@nixpkgs.nixlore.dev>
In-Reply-To: <601909@nixpkgs.nixlore.dev>
References: <601909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601909#pullrequestreview-6320828706
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Backporting because using scopebuddy from unstable on top of stable steam doesn't work (libGL.so.1 not found).

Reviewed-by: ilkecan <ilkecan@users.noreply.github.com>
