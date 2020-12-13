From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.thinc: 7.4.4 -> 7.4.5
Date: Sun, 13 Dec 2020 07:46:11 +0000
Message-ID: <106730.c743969167@nixpkgs.nixlore.dev>
In-Reply-To: <106730@nixpkgs.nixlore.dev>
References: <106730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106730#issuecomment-743969167
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * [ ]  Commits Should probably be squashed

I don't think commits should be squashed. Having formatting changes and a version bump in the same commit makes diff-ing hard.

(Also, I have seen other PRs rejected because people do formatting changes and a version bump in one commit ;) .)
