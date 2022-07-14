From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.94.0 -> 4.95.0
Date: Thu, 14 Jul 2022 17:21:00 +0000
Message-ID: <179945.c1184703041@nixpkgs.nixlore.dev>
In-Reply-To: <179945@nixpkgs.nixlore.dev>
References: <179945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179945#issuecomment-1184703041
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is failing on hydra: https://hydra.nixos.org/build/183734819. 

See https://github.com/lsof-org/lsof/pull/226 and https://github.com/lsof-org/lsof/pull/233 for fixes of libproc backend.
