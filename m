From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create boot.loader.systemd-boot.rebootForBitlocker option
Date: Mon, 05 Aug 2024 13:52:37 +0000
Message-ID: <253260.r2219069006@nixpkgs.nixlore.dev>
In-Reply-To: <253260@nixpkgs.nixlore.dev>
References: <253260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253260#pullrequestreview-2219069006
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine to me. Rebuilding is not a concern here. 

Maybe we should eventually expose a settings option for `loader.conf` so we don't have re-implement interfaces for every feature.

Reviewed-by: nikstur <nikstur@users.noreply.github.com>
