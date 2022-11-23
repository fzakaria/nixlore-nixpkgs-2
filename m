From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 2.0.3 -> 2.0.4
Date: Wed, 23 Nov 2022 23:25:21 +0000
Message-ID: <202542.c1325766504@nixpkgs.nixlore.dev>
In-Reply-To: <202542@nixpkgs.nixlore.dev>
References: <202542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202542#issuecomment-1325766504
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arcz I don't have any problem with merging this as-is, but it is possible echidna will just break again after we merge in https://github.com/NixOS/nixpkgs/pull/202022.

Would you rather rebase this on `haskell-updates`?  If not, I can go ahead and just merge this in.
