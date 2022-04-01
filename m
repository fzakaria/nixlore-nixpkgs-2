From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Fri, 01 Apr 2022 19:42:00 +0000
Message-ID: <166334.r929353079@nixpkgs.nixlore.dev>
In-Reply-To: <166334@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#pullrequestreview-929353079
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for this.

The commit message should also mention that this fixes https://github.com/NixOS/nixpkgs/issues/160527 too and contain a few sentences to explain the motivation for this change (e.g., advantages and drawbacks) before we merge this.
