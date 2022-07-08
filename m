From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add pkgs.callOverlay function
Date: Fri, 08 Jul 2022 18:23:42 +0000
Message-ID: <180557.c1179255729@nixpkgs.nixlore.dev>
In-Reply-To: <180557@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557#issuecomment-1179255729
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am quite happy with the result. Big thanks to @zimbatm for pointing out that `pkgs.extend` is not as cheap as I expected.
