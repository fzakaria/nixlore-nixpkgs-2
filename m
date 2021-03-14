From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nss: 3.51 -> 3.52
Date: Sun, 14 Mar 2021 11:29:54 +0000
Message-ID: <116276.c798890949@nixpkgs.nixlore.dev>
In-Reply-To: <116276@nixpkgs.nixlore.dev>
References: <116276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116276#issuecomment-798890949
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the amount of rebuilds and the importance of firefox, I think its indeed fine to push it to master directly. If I recall correctly channels don't advance without firefox anyway.

You could also target staging-next or cherry-pick the required bump from there.
