From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 5.1.0 -> 5.1.1
Date: Tue, 22 Jun 2021 21:44:19 +0000
Message-ID: <127810.c866357608@nixpkgs.nixlore.dev>
In-Reply-To: <127810@nixpkgs.nixlore.dev>
References: <127810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127810#issuecomment-866357608
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the Darwin failures are unrelated. Aarch64 was also disabled at one point, but that seems to have been due to the now-fixed failure, so I left that on, and disabled Darwin.
