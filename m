From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seatd: rename from libseat; build binary too; enable embedded seatd in library
Date: Fri, 25 Jun 2021 09:48:49 +0000
Message-ID: <128051.r692652230@nixpkgs.nixlore.dev>
In-Reply-To: <128051@nixpkgs.nixlore.dev>
References: <128051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128051#pullrequestreview-692652230
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I mostly added this as `libseat` since NixOS integrates sytemd by default, but for other distributions using nix packages this makes sense.

Reviewed-by: Emantor <Emantor@users.noreply.github.com>
