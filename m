From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add --specialisation to nixos-rebuild
Date: Tue, 11 Jul 2023 19:43:14 +0000
Message-ID: <207466.c1631414063@nixpkgs.nixlore.dev>
In-Reply-To: <207466@nixpkgs.nixlore.dev>
References: <207466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207466#issuecomment-1631414063
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to make `--specialisation` work for `build-vm` as well? I assume some logic needs to be added to `nixBuild`/`nixFlakeBuild`?
