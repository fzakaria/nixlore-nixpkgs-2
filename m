From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: deprecate isNull
Date: Sun, 12 Mar 2023 22:55:27 +0000
Message-ID: <219747.r1336098592@nixpkgs.nixlore.dev>
In-Reply-To: <219747@nixpkgs.nixlore.dev>
References: <219747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219747#pullrequestreview-1336098592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I carefully looked at everything and did not notice anything that would change the code outcome. `nixos-install-tools` is rebuild everytime lib changes even if the code is identical.

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
