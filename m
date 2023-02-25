From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Sat, 25 Feb 2023 19:14:07 +0000
Message-ID: <207766.c1445185399@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#issuecomment-1445185399
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What makes you think that? Shouldn't the output be the same? Why shouldn't it be?

It's easier to review smaller non-intrusive changes first. Then doing the rest later.

Most of the stuff in this PR is refactoring the existing electron packages which makes the whole review harder and takes away the focus from reviewing the important stuff.
