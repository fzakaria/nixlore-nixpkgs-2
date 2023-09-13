From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: rename passwordFile in hashedPasswordFile
Date: Wed, 13 Sep 2023 08:59:17 +0000
Message-ID: <254080.c1717228178@nixpkgs.nixlore.dev>
In-Reply-To: <254080@nixpkgs.nixlore.dev>
References: <254080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254080#issuecomment-1717228178
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, damn: I missed that the update-users-groups.pl script refers directly to the old option name.
I'm not sure how the tests passed despite this...
