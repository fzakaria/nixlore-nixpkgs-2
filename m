From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix steamwebhelper
Date: Sat, 11 Sep 2021 12:23:24 +0000
Message-ID: <137307.c917398607@nixpkgs.nixlore.dev>
In-Reply-To: <137307@nixpkgs.nixlore.dev>
References: <137307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137307#issuecomment-917398607
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TredwellGit I suggest removing pango trades launching steam for various cryptic game failures across more than just Screeps. It's removing a 2 year old implicit dependency.
