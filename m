From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipython: disable clipboard test on darwin (targeting master)
Date: Sun, 27 Feb 2022 11:19:01 +0000
Message-ID: <162047.r894490951@nixpkgs.nixlore.dev>
In-Reply-To: <162047@nixpkgs.nixlore.dev>
References: <162047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162047#pullrequestreview-894490951
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is what I would do too, rather than stubbing out a fake pbcopy/pbpaste.

Reviewed-by: toonn <toonn@users.noreply.github.com>
