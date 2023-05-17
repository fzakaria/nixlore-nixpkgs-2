From: "CedricFinance" <CedricFinance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.46.0 -> 0.47.0
Date: Wed, 17 May 2023 20:22:02 +0000
Message-ID: <232431.c1552017398@nixpkgs.nixlore.dev>
In-Reply-To: <232431@nixpkgs.nixlore.dev>
References: <232431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232431#issuecomment-1552017398
X-GitHub-Login: CedricFinance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks good to me.
`Cargo.lock` matches with https://raw.githubusercontent.com/Wilfred/difftastic/0.47.0/Cargo.lock
`GIT_EXTERNAL_DIFF=difft git diff` works.
