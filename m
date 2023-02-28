From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-icon-theme: fix cross
Date: Tue, 28 Feb 2023 23:03:42 +0000
Message-ID: <217754.c1449061496@nixpkgs.nixlore.dev>
In-Reply-To: <217754@nixpkgs.nixlore.dev>
References: <217754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217754#issuecomment-1449061496
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Correct me if I'm wrong, but this particular icon theme doesn't have a parent, does it? What we're doing here is saying that this icon theme has no dependencies, not that no other icon themes are allowed to depend on this one.

I just wanted to say that the absence of dependencies is not because it is an icon theme. The way it has been said in the comments may wrongly suggest that this is the reason.
