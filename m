From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbluray: fix various java related issues
Date: Mon, 15 Aug 2022 17:54:55 +0000
Message-ID: <186474.c1215509533@nixpkgs.nixlore.dev>
In-Reply-To: <186474@nixpkgs.nixlore.dev>
References: <186474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186474#issuecomment-1215509533
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've added an ifdef to make it compile even without being optional, this should take care of that.
