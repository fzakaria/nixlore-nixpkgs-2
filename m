From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Mon, 09 Oct 2023 07:31:21 +0000
Message-ID: <257792.c1752477289@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1752477289
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, is there a shortlist failed builds with most dependents like https://zh.fail/.

Yes, linked from the top of every staging-next PR: https://malob.github.io/nix-review-tools-reports/

But in this case there does not seem anything interesting in there.  The failures are individual builds or small groups, except for `nix` on darwin mentioned above.
