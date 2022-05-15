From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqrtr-glib: only enable gtk-doc when not cross-compiling
Date: Sun, 15 May 2022 20:15:41 +0000
Message-ID: <171628.c1127018123@nixpkgs.nixlore.dev>
In-Reply-To: <171628@nixpkgs.nixlore.dev>
References: <171628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171628#issuecomment-1127018123
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified with diffoscope that strictDeps doesn't change anything except the hash.
