From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] python310Packages.google-*: mass update
Date: Thu, 25 Aug 2022 23:22:43 +0000
Message-ID: <187800.c1227848755@nixpkgs.nixlore.dev>
In-Reply-To: <187800@nixpkgs.nixlore.dev>
References: <187800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187800#issuecomment-1227848755
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fixed goobook but now 6 scikit-learn tests are crashing which I leave up to you since they seem to be unrelated to google-* bumps.

Yeah, those seem entirely unrelated so I'm not worried about those.

The apache-beam failure breaks a lot of stuff though. Would that be a difficult fix?
