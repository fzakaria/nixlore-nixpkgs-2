From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: Module broken for existing users due to legacy `fs` backend no longer being supported
Date: Fri, 04 Nov 2022 13:13:22 +0000
Message-ID: <199318.c1303524494@nixpkgs.nixlore.dev>
In-Reply-To: <199318@nixpkgs.nixlore.dev>
References: <199318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199318#issuecomment-1303524494
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will try to take a look at this on the weekend. I also need to check if the the test under `nixos/tests/minio.nix` would catch this.
