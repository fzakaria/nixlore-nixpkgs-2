From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/libinput: change mouse device defaults
Date: Fri, 05 Feb 2021 03:52:12 +0000
Message-ID: <110350.c773768916@nixpkgs.nixlore.dev>
In-Reply-To: <110350@nixpkgs.nixlore.dev>
References: <110350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110350#issuecomment-773768916
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would splitting this PR in smaller parts make it easier to review? The most important part (the changes to libinput module) can be only one separate PR for example, while the other changes (the refactoring in synaptics, tests) can be another PRs.

WDYT @lheckemann ?
