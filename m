From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add missing lib inputs
Date: Wed, 03 Mar 2021 13:26:54 +0000
Message-ID: <114290.c789712931@nixpkgs.nixlore.dev>
In-Reply-To: <114290@nixpkgs.nixlore.dev>
References: <114290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114290#issuecomment-789712931
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we somehow redo it to use recurseIntoAttrs or at least eval an beets with all plugins?

I have an idea for it, but it would be a larger refactor and would probably require feedback from the `beets` maintainers. I'm not sure if it would be easier to do it a separate PR.
