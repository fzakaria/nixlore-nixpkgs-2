From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: run parallel build for 'make' commands
Date: Mon, 09 Jan 2023 09:18:35 +0000
Message-ID: <209659.r1240149967@nixpkgs.nixlore.dev>
In-Reply-To: <209659@nixpkgs.nixlore.dev>
References: <209659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209659#pullrequestreview-1240149967
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Silly me, of course `enableParallelBuilding = true;` has no effect on manually called `make`. Monday morning 🧠🤦😅

The changes in this PR look good to me. Well done, @trofi 👍

Reviewed-by: afh <afh@users.noreply.github.com>
