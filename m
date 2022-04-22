From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unpack-bootstrap-tools.sh: use patchelf to undo nuke-refs and nothing else
Date: Fri, 22 Apr 2022 07:38:37 +0000
Message-ID: <161925.c1106113197@nixpkgs.nixlore.dev>
In-Reply-To: <161925@nixpkgs.nixlore.dev>
References: <161925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161925#issuecomment-1106113197
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have significantly cleaned this up and rewritten the commit message to clarify the motivation (duplicated as the top comment in this PR).

Note that there are two commits in this PR; the first commit is #169746 which needs to be included here in order to pass CI.  Only the second commit is specific to this PR.
