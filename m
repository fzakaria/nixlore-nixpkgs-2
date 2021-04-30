From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: ensure polkit rules are loaded (fix #121121)
Date: Fri, 30 Apr 2021 08:29:04 +0000
Message-ID: <121246.r648996303@nixpkgs.nixlore.dev>
In-Reply-To: <121246@nixpkgs.nixlore.dev>
References: <121246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121246#pullrequestreview-648996303
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The module change LGTM, and fixes the linked issue for me.

I think the contributing guide suggests amending the commit message to have `nixos/pcscd: ` as a prefix, so for consistency with other commit messages, it might be worth updating that before merging.

Thanks for the fix and helping dig into the issue!

Reviewed-by: euank <euank@users.noreply.github.com>
