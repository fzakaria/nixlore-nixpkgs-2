From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Update Haskell package set to Stackage Nightly 2021-04-15 (plus other fixes)
Date: Fri, 23 Apr 2021 08:21:15 +0000
Message-ID: <119652.c825487892@nixpkgs.nixlore.dev>
In-Reply-To: <119652@nixpkgs.nixlore.dev>
References: <119652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119652#issuecomment-825487892
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Just fyi, after it slipped through last week I have fixed the build failure of reflex-dom on master expecting that you would merge master into haskell-updates some time this week. I don‘t  dare cherry-picking the commit to haskell-updates now, because I fear the merge conflicts. I thought I‘d mention it, so you know and don‘t mark that package broken.
