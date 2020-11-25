From: "Fuseteam" <Fuseteam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8102: bootstrap with ghc8102BinaryMinimal on aarch32
Date: Wed, 25 Nov 2020 02:04:33 +0000
Message-ID: <104683.c733414769@nixpkgs.nixlore.dev>
In-Reply-To: <104683@nixpkgs.nixlore.dev>
References: <104683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104683#issuecomment-733414769
X-GitHub-Login: Fuseteam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have now verified with [github actions](https://github.com/Fuseteam/thefloweringash-armv7/runs/1451132015?check_suite_focus=true) that it no longer runs into the same issue with this change. the job obviously fails due to not actually being set up for cross compilation but that's outside the scope of this issue i think
