From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] nixified-ai
Date: Sat, 14 Oct 2023 00:57:51 +0000
Message-ID: <260968.r1677604190@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968#pullrequestreview-1677604190
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi! Welcome to packaging nix.
First thing's first, please check [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), specifically [this section](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).
You will need to add yourself to the maintainers and change the maintainers of the new packages you submit to yourself.
In the case of this commit, I would personally do ``python3Packages.analytics-python: init at 1.4.0``
