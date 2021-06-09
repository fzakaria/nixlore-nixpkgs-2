From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: needs networkmanager to avoid crash for some users
Date: Wed, 09 Jun 2021 17:42:03 +0000
Message-ID: <126381.c857901988@nixpkgs.nixlore.dev>
In-Reply-To: <126381@nixpkgs.nixlore.dev>
References: <126381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126381#issuecomment-857901988
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind testing? 
```
nixpkgs-review pr 120829 --package steam
./results/steam/bin/steam
```
