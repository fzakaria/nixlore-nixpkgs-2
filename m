From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam_mount: fix cryptmount options
Date: Sat, 20 May 2023 11:13:24 +0000
Message-ID: <232873.c1555889262@nixpkgs.nixlore.dev>
In-Reply-To: <232873@nixpkgs.nixlore.dev>
References: <232873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232873#issuecomment-1555889262
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I can confirm. `fstrim` now works as expected. Thanks again for the effort. I think the global option is also a great idea.
