From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 9.1.4 -> 9.2.0
Date: Mon, 29 Nov 2021 17:50:09 +0000
Message-ID: <147845.r818125588@nixpkgs.nixlore.dev>
In-Reply-To: <147845@nixpkgs.nixlore.dev>
References: <147845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147845#pullrequestreview-818125588
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. Please run the file through `nixpkgs-fmt`.
2. Change `meta.homepage` to `https://www.postman.com/`, as the current is only a referrer.
3. Add the pre- and post-hooks to `installPhase`.
