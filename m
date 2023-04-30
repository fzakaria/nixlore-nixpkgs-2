From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cimg lockstep
Date: Sun, 30 Apr 2023 14:01:41 +0000
Message-ID: <228986.c1529032626@nixpkgs.nixlore.dev>
In-Reply-To: <228986@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986#issuecomment-1529032626
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Paging @jtojnar if they had any comments about any of the changes, since they wrote most of this at some point

I do not see other changes than bump and some trivial formatting changes (`finalAttrs` switch and attribute reordering). Ideally, for messy diffs like this, there should either be a one commit per change, or the changes should at least be listed in the commit message so that reviewer knows they did not miss anything.
