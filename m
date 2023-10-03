From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Tue, 03 Oct 2023 11:54:52 +0000
Message-ID: <242009.r1655018162@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#pullrequestreview-1655018162
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The InputMethod issue appears to have been caused by testing a stale SDDM on my end. Everything appears to work well (except for the known cosmetic issues), it's nice and simple, in line with upstream defaults, and people who really want to use KWin can do so without recompiling SDDM.

Reviewed-by: alois31 <alois31@users.noreply.github.com>
