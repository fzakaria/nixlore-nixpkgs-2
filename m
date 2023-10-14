From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llpp: fix build
Date: Sat, 14 Oct 2023 13:44:19 +0000
Message-ID: <260982.c1762920500@nixpkgs.nixlore.dev>
In-Reply-To: <260982@nixpkgs.nixlore.dev>
References: <260982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260982#issuecomment-1762920500
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also remove `fix-build-bash.patch` from the dir since that now seems unused as of #219867 but didn't get removed in that PR? (cc @wegank to confirm it can just be removed now)
