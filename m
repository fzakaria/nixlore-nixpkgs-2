From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.nixpkgs-check-by-name: Fix for symlinked tempdirs
Date: Mon, 11 Sep 2023 13:55:10 +0000
Message-ID: <254435.c1713939848@nixpkgs.nixlore.dev>
In-Reply-To: <254435@nixpkgs.nixlore.dev>
References: <254435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254435#issuecomment-1713939848
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I added the error message to the code and commit message. I also added a test to make sure we don't run into this again.
