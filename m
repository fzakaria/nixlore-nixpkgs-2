From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: add support for command line arguments
Date: Sat, 04 Sep 2021 00:21:38 +0000
Message-ID: <136591.c912873800@nixpkgs.nixlore.dev>
In-Reply-To: <136591@nixpkgs.nixlore.dev>
References: <136591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136591#issuecomment-912873800
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize this PR is extremely similar to https://github.com/NixOS/nixpkgs/pull/115961, but I believe since we are already using a wrapper, it is easily to customize the wrapper hook itself than to vendor a distro-specific patch.
