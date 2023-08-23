From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Wed, 23 Aug 2023 11:53:33 +0000
Message-ID: <250805.c1689825300@nixpkgs.nixlore.dev>
In-Reply-To: <250805@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#issuecomment-1689825300
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the confusion: I was rushing things through as I'll have little time over the next few weeks. We should review each group of commits on its own, in this case starting first with #250963. The draft of `__buildEnv` here serves to verify that the multi-output implementation has the functionality required. In fact I'll now update my scope draft too, again to verify that multi-output works as intended.
