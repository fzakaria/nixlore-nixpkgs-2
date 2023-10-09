From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Mon, 09 Oct 2023 09:19:25 +0000
Message-ID: <257792.c1752627247@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1752627247
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't.  If it's sufficiently safe, I'd rather defer to ship it together e.g. with the high-severity curl fix announced for Wednesday.  (Though I'm not sure how exactly it will happen for master/unstable, as we still have thousands of regressed builds of staging-next in comparison with master.)
