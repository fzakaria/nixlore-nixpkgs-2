From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gollum does not include dependencies for non-default renderers (org-mode etc.)
Date: Mon, 07 Dec 2026 23:20:50 +0000
Message-ID: <130131.c7499305984@nixpkgs.nixlore.dev>
In-Reply-To: <130131@nixpkgs.nixlore.dev>
References: <130131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130131#issuecomment-7499305984
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening: #130683 fixed Org, but ReStructuredText is still broken. With gollum 6.1.0 from current master, a .rst page shows Failed to render page: No such file or directory - python3; it renders once python3 with docutils is on PATH. Sorry for closing over your "Still relevant" comment.
