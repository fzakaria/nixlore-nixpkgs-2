From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maestral-gui: 1.3.1 -> 1.4.2
Date: Tue, 16 Feb 2021 21:33:32 +0000
Message-ID: <113211.c780131263@nixpkgs.nixlore.dev>
In-Reply-To: <113211@nixpkgs.nixlore.dev>
References: <113211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113211#issuecomment-780131263
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the review, I added the imports check to `desktop-notifier` and also removed the redundant `stdenv` argument to `maestral`. These fixes have been rebased into the relevant commits.
