From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] sageWithDoc: fix documentation symlinks
Date: Sun, 30 May 2021 01:46:11 +0000
Message-ID: <124886.c850925900@nixpkgs.nixlore.dev>
In-Reply-To: <124886@nixpkgs.nixlore.dev>
References: <124886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124886#issuecomment-850925900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In #123698, I tried fixing our documentation static resource symlinks but made a mistake while doing so. This PR targets the 21.05 release branch, but I will "forward port" this.

Please target master first. Fixing something in a release branch is only allowed when the bug only exists there.
