From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fm-tune: init at 1.1
Date: Sun, 18 Jun 2023 23:58:32 +0000
Message-ID: <171243.c1596312192@nixpkgs.nixlore.dev>
In-Reply-To: <171243@nixpkgs.nixlore.dev>
References: <171243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171243#issuecomment-1596312192
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be better to rename the package to fm-tune, I guess we normalize package names in the most cases

If you'd do that, please add the `meta.mainProgram = "fm_tune";` attribute. In anycase, please fix the merge conflicts.
