From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.dbaeumer.vscode-eslint: 2.2.6 -> 2.4.0
Date: Fri, 17 Mar 2023 07:10:41 +0000
Message-ID: <221316.c1473278603@nixpkgs.nixlore.dev>
In-Reply-To: <221316@nixpkgs.nixlore.dev>
References: <221316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221316#issuecomment-1473278603
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR @robbevp 

If it is backward compatible with version 2.2.6 then you could backport the change on the channel 22.11 by simply adding the label `backport release-22.11` on this PR.
