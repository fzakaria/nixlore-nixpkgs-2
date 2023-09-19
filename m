From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 7.10.3 -> 7.10.5
Date: Tue, 19 Sep 2023 15:48:19 +0000
Message-ID: <255972.r1633636571@nixpkgs.nixlore.dev>
In-Reply-To: <255972@nixpkgs.nixlore.dev>
References: <255972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255972#pullrequestreview-1633636571
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks OK and I made a quick test everything seems fine.

How do you feel about bumping to the 8.1.2 version? The 7.10.x branch is EOL since mid July so it will not get the latest security fixes. The 8.1.x branch is the new ESR.
The upgrade to 8.1.x from 7.10.x is painless AFAIK.

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
