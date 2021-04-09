From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pango: devdoc target is not reproducible
Date: Fri, 09 Apr 2021 16:31:04 +0000
Message-ID: <118910.c816803465@nixpkgs.nixlore.dev>
In-Reply-To: <118910@nixpkgs.nixlore.dev>
References: <118910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118910#issuecomment-816803465
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest commit should address all issues, but I need help reproducing the (lack of) reproducibility. Can anyone check compiling pango before/after patching, to confirm the `devhelp` and `index.json` diffs are now gone? Thanks.
