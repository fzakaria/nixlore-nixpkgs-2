From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Restructure staging workflow description
Date: Sun, 20 Aug 2023 12:13:32 +0000
Message-ID: <243177.c1685268976@nixpkgs.nixlore.dev>
In-Reply-To: <243177@nixpkgs.nixlore.dev>
References: <243177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243177#issuecomment-1685268976
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/245243 I effectively rewrote those parts of the contribution manual. There's now a dedicated section to explain which branch should be used [here](https://github.com/NixOS/nixpkgs/blob/f03d4e0eec54bd1b344977bfc172446c56c95987/CONTRIBUTING.md#branch-conventions) (linked to from a new section on how to make a pull request [here](https://github.com/NixOS/nixpkgs/blob/f03d4e0eec54bd1b344977bfc172446c56c95987/CONTRIBUTING.md#how-to-create-pull-requests)), and a section explaining how merged PR's propagate [here](https://github.com/NixOS/nixpkgs/blob/f03d4e0eec54bd1b344977bfc172446c56c95987/CONTRIBUTING.md#flow-of-merged-pull-requests).

It's not perfect, but it's better than before, and maybe good enough for this to be closable.
