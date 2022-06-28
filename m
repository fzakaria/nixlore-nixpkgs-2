From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [22.05] awscli2: 2.5.6 -> 2.7.9
Date: Tue, 28 Jun 2022 00:26:16 +0000
Message-ID: <179393.c1168074108@nixpkgs.nixlore.dev>
In-Reply-To: <179393@nixpkgs.nixlore.dev>
References: <179393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179393#issuecomment-1168074108
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bryanasdev000: it looks like we both missed the failed backport in #177953, so I am just grabbing all the intervening commits and backporting them all (which does apply cleanly). Happy to squash them if you would rather this be a single atomic change.
