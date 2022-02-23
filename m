From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost178: init at 1.78.0
Date: Wed, 23 Feb 2022 19:50:50 +0000
Message-ID: <161568.c1049153748@nixpkgs.nixlore.dev>
In-Reply-To: <161568@nixpkgs.nixlore.dev>
References: <161568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161568#issuecomment-1049153748
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since default boost is being updated, this PR is going to cause a mass-rebuild (500+ packages). It needs to be rebased on staging, otherwise LGTM.
