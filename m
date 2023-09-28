From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpodder: 3.11.1 -> 3.11.3
Date: Thu, 28 Sep 2023 19:39:57 +0000
Message-ID: <257872.c1739902026@nixpkgs.nixlore.dev>
In-Reply-To: <257872@nixpkgs.nixlore.dev>
References: <257872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257872#issuecomment-1739902026
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs fine locally. Complains about missing Mutagen library if the tagging extension is enabled, but this is a longstanding issue not affected by this PR.
