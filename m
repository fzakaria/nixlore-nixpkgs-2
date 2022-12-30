From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: khal won't build on master because of failing tests
Date: Fri, 30 Dec 2022 07:18:22 +0000
Message-ID: <205014.c1367764542@nixpkgs.nixlore.dev>
In-Reply-To: <205014@nixpkgs.nixlore.dev>
References: <205014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205014#issuecomment-1367764542
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build nixpkgs#khal` indeed succeeds. Upstream also has an open PR for this issue: https://github.com/pimutils/khal/pull/1216

Should  we keep this issue open to undo #207992 when the upstream PR is merged or just close this issue here?
