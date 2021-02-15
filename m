From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-session: Fix 2 minute shutdown delay
Date: Mon, 15 Feb 2021 03:37:38 +0000
Message-ID: <113171.c778916676@nixpkgs.nixlore.dev>
In-Reply-To: <113171@nixpkgs.nixlore.dev>
References: <113171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113171#issuecomment-778916676
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My test was with 55 (as seen here) and not 56, but it also works with both 55 and 56. There’s a very simple reproduction recipe in #113165 if you want to experiment.
