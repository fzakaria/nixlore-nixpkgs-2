From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/remove-old-aliases.py: script to remove aliases older than $date
Date: Mon, 21 Feb 2022 11:10:09 +0000
Message-ID: <152162.c1046760063@nixpkgs.nixlore.dev>
In-Reply-To: <152162@nixpkgs.nixlore.dev>
References: <152162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152162#issuecomment-1046760063
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is sad that we restrain ourselves from implementing solutions we deem better because of fear of performance regressions (this is not the first time I see this). Obviously the "correct" way would be to implement both and then measure the performance impact to determine if it is worth it. Of course, this is not a practical approach because it requires more than double the amount of work. :(
