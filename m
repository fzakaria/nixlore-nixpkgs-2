From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add a patch to fix Docker buildkit when using ZFS graph driver.
Date: Sat, 19 Mar 2022 23:28:11 +0000
Message-ID: <163475.c1073129547@nixpkgs.nixlore.dev>
In-Reply-To: <163475@nixpkgs.nixlore.dev>
References: <163475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163475#issuecomment-1073129547
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, changed to `fetchpatch` with the PR as the patch source (so I dropped linking the PR from the comment again). The PR ix also linked in the commit message. I have also rebased on top of master.

If this is not what you wanted, then please do let me know what changes you require.
