From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subversion: 1.14.1 -> 1.14.2; subversion_1_10: 1.10.7 -> 1.10.8
Date: Wed, 13 Apr 2022 01:48:31 +0000
Message-ID: <168433.c1097466411@nixpkgs.nixlore.dev>
In-Reply-To: <168433@nixpkgs.nixlore.dev>
References: <168433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168433#issuecomment-1097466411
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While checking why we have two releases I noticed that both releases are LTS versions. They receive 4 years of support and 1.10 was first released on 2018-04-13, so it's probably wise to remove it before the 22.05 release.
