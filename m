From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ppp: 2.4.9 -> 2.5.0
Date: Tue, 23 May 2023 11:36:43 +0000
Message-ID: <217132.c1559117434@nixpkgs.nixlore.dev>
In-Reply-To: <217132@nixpkgs.nixlore.dev>
References: <217132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217132#issuecomment-1559117434
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unrecognized option 'nomultilink'

Apparently we're building without multilink support now. Stumbled over this while upgrading my router to 23.05.
