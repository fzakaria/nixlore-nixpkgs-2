From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 16 May 2021 08:01:16 +0000
Message-ID: <122068.c841783525@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-841783525
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Biggest issue, I think: almost a third of darwin jobs still hasn't finished.  I expect that merging now would probably complicate ZHF on darwin, though perhaps later today the ratio will fall sufficiently low.

The next staging-next cycle is planned to merge in less than a week and it also contains rebuild of darwin stdenv, so we might very well encounter this again.
