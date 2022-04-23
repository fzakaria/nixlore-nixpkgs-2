From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: remove perl enableThreading=false override from stage1
Date: Sat, 23 Apr 2022 00:30:41 +0000
Message-ID: <169746.c1107071404@nixpkgs.nixlore.dev>
In-Reply-To: <169746@nixpkgs.nixlore.dev>
References: <169746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169746#issuecomment-1107071404
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, yes, both #161925 and this PR require each other.  Please see the boldfaced paragraph (which I have just added) in the topmost comment.  I have also bundled #161925's commit with this PR in order to keep CI happy.
