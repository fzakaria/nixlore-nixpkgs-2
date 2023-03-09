From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Retire committers who haven't contributed since 2022-01-01 (RFC55)
Date: Thu, 09 Mar 2023 21:58:01 +0000
Message-ID: <216177.c1462880559@nixpkgs.nixlore.dev>
In-Reply-To: <216177@nixpkgs.nixlore.dev>
References: <216177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216177#issuecomment-1462880559
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running a bit more analysis on the data collected with the above script, it seems 20.2% of 2022 reviews were *self* merged and a total of 155 contributors did this at least once.

It seems to be me, from a security standpoint, it would be highly desirable to restrict self-merge rights to a very small number of highly trusted contributors (which probably should be counted on one hand), if any.
