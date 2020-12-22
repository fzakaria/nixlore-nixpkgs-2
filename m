From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.greenclip: don't mark as broken
Date: Tue, 22 Dec 2020 08:53:14 +0000
Message-ID: <107380.c749427002@nixpkgs.nixlore.dev>
In-Reply-To: <107380@nixpkgs.nixlore.dev>
References: <107380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107380#issuecomment-749427002
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was under the impression the Haskell package set was periodically re-generated automatically by some cron job which is why I thought it was sufficient to just edit the .yaml config which would propagate to the .nix files on the next update.
Do you know if that's still the case or should I edit the .nix files directly as well?
