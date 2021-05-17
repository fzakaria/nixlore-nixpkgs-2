From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Document wrapper script and show excludes file path
Date: Mon, 17 May 2021 04:31:36 +0000
Message-ID: <107938.c841976201@nixpkgs.nixlore.dev>
In-Reply-To: <107938@nixpkgs.nixlore.dev>
References: <107938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107938#issuecomment-841976201
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback @dotlambda.

The wrapper script was a good addition because it provides a convenient way for users to test their backups.
As you know, a backup can't be trusted unless it's regularly tested.
If there is a better way of testing backups made by the borgbackup module, please let us know and we can document it.
