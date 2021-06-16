From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritzing: 0.9.4-498 -> 0.9.6
Date: Wed, 16 Jun 2021 20:01:25 +0000
Message-ID: <125395.c862673966@nixpkgs.nixlore.dev>
In-Reply-To: <125395@nixpkgs.nixlore.dev>
References: <125395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125395#issuecomment-862673966
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to use script to build Fritzing. Generated Makefile gives better output than script. We don't need to install parts and other meta stuff manually.
