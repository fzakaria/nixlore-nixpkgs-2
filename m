From: "HugoReeves" <HugoReeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tarpaulin: support darwin
Date: Thu, 05 Aug 2021 00:34:09 +0000
Message-ID: <132716.r722841513@nixpkgs.nixlore.dev>
In-Reply-To: <132716@nixpkgs.nixlore.dev>
References: <132716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132716#pullrequestreview-722841513
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and executes on MacOS/Darwin. LGTM
Removal of the platform specification on line 28 of default.nix shouldn't cause issues from what I understand.

Reviewed-by: HugoReeves <HugoReeves@users.noreply.github.com>
