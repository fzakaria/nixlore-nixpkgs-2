From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] submitting-changes.chapter.md: explain *why* we have three branches
Date: Wed, 12 Jul 2023 19:34:51 +0000
Message-ID: <225920.c1633100036@nixpkgs.nixlore.dev>
In-Reply-To: <225920@nixpkgs.nixlore.dev>
References: <225920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225920#issuecomment-1633100036
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Really what the whole thing is about is an optimization of resource use, and the setup is a particular solution motivated by the phenomenon of mass rebuilds. The text should reflect that and present the information it already contains in the following order

@fricklerhandwerk, you make several good suggestions on how to improve the prose here.  However a mediocre explanation (this PR) is better than no explanation at all (which is what is currently in-tree).

I've committed all of your suggested changes except the one that deleted the color legend.

The remainder of your comments are suggestions on how to make the prose in this PR better, rather than indicating that the explanation is worse than no explanation at all.  I'm going to merge this PR now so that I don't have to keep rebasing it.  If you would like to submit a follow-up PR to improve the wording I would be happy to review it.
