From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 4.3 -> 4.4
Date: Tue, 24 Aug 2021 21:33:38 +0000
Message-ID: <135527.c904992110@nixpkgs.nixlore.dev>
In-Reply-To: <135527@nixpkgs.nixlore.dev>
References: <135527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135527#issuecomment-904992110
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi Only leave your proposed changes on the branch, but remove other stuff left over from staging. If you push your branch and GitHub sees that there are no changes compared to base branch, it will assume that you want to close the PR and do so for you. Step 3 is not needed at all. Step 2 you already did.
