From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibm-sw-tpm2: 1661 -> 1682
Date: Wed, 12 Oct 2022 04:32:21 +0000
Message-ID: <195584.c1275573921@nixpkgs.nixlore.dev>
In-Reply-To: <195584@nixpkgs.nixlore.dev>
References: <195584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195584#issuecomment-1275573921
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added this only as a check dependency for `tpm2-tss`, if this still passes tests then LGTM. Diff also looks good to me.

@ofborg build tpm2-tss
