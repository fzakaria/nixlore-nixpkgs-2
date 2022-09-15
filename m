From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac: 1.3.4 -> 1.4.0
Date: Thu, 15 Sep 2022 18:12:39 +0000
Message-ID: <191208.c1248439152@nixpkgs.nixlore.dev>
In-Reply-To: <191208@nixpkgs.nixlore.dev>
References: <191208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191208#issuecomment-1248439152
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you only trigger problems if you get - at some point - many commits between your target branch (as selected on GitHub) and your head branch for the PR.  Normally that only happens when changing bases (and not always).
