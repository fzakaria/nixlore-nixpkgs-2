From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: fix aarch64 build
Date: Sat, 22 Jan 2022 13:51:53 +0000
Message-ID: <156167.r860207945@nixpkgs.nixlore.dev>
In-Reply-To: <156167@nixpkgs.nixlore.dev>
References: <156167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156167#pullrequestreview-860207945
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not quite sure about the bundling with `!haveDell`, but I can confirm this fixes the build on aarch64-linux.

Reviewed-by: mweinelt <mweinelt@users.noreply.github.com>
