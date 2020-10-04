From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03: `nixos-rebuild --upgrade`failing due to fontforge-20200314 build failure
Date: Sun, 04 Oct 2020 14:33:57 +0000
Message-ID: <98475.c703264532@nixpkgs.nixlore.dev>
In-Reply-To: <98475@nixpkgs.nixlore.dev>
References: <98475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98475#issuecomment-703264532
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DiegoAlbertoTorres Thanks, I opened some PRs to fix `monoid` on `nixos-20.03`, `nixos-20.09` and `nixos-unstable`.

@codingkoi Any chance that you were also affected by the `monoid` package? I think it's likely and if its the case we could close this issue.
