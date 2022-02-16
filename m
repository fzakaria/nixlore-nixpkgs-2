From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current GNOME ISO exceeds Hydra output limit on Hydra
Date: Wed, 16 Feb 2022 03:16:09 +0000
Message-ID: <159612.c1041052996@nixpkgs.nixlore.dev>
In-Reply-To: <159612@nixpkgs.nixlore.dev>
References: <159612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159612#issuecomment-1041052996
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would not that also destroy debugging symbols? We want those for webkit because having people rebuild webkit to report crashes is not really feasible.
