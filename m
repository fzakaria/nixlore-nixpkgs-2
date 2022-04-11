From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Mon, 11 Apr 2022 09:12:13 +0000
Message-ID: <137939.c1094780083@nixpkgs.nixlore.dev>
In-Reply-To: <137939@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#issuecomment-1094780083
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tested this again and unfortunately this doesn't build on Darwin due to a setting made in boost that affects the boost 1.77 build on Darwin. I've filed an issue here #162699. Should be an easy fix.

This issue was closed by #168165, which was merged into master.
