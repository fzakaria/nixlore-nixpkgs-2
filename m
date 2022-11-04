From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add tzdata as dependency and set tzdir env var
Date: Fri, 04 Nov 2022 11:31:56 +0000
Message-ID: <199163.r1168371184@nixpkgs.nixlore.dev>
In-Reply-To: <199163@nixpkgs.nixlore.dev>
References: <199163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199163#pullrequestreview-1168371184
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Patch and commit message are good now.

I'm still unable to reproduce this issue on NixOS however and I still think our Emacs should just use the system tzdata rather than using env vars.
