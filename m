From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: fix flaky cntr test
Date: Thu, 03 Mar 2022 06:37:43 +0000
Message-ID: <162582.c1057724692@nixpkgs.nixlore.dev>
In-Reply-To: <162582@nixpkgs.nixlore.dev>
References: <162582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162582#issuecomment-1057724692
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ofborg` doesn't seem to like `cntr`

@ofborg test cntr.docker cntr.nixos-container cntr.podman
