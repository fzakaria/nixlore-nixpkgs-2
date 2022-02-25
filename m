From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: 5.4.0 -> 5.4.1
Date: Fri, 25 Feb 2022 10:02:26 +0000
Message-ID: <161743.c1050709939@nixpkgs.nixlore.dev>
In-Reply-To: <161743@nixpkgs.nixlore.dev>
References: <161743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161743#issuecomment-1050709939
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 After a second check, I found that the changes somehow haven't been included, and the substitutions are still needed to keep it build on Darwin. It seems that I didn't understand their release model rightly.

Sorry for the trouble.
