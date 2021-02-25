From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-validation-layers: fix bug related to XDG_DATA_DIRS
Date: Thu, 25 Feb 2021 08:59:23 +0000
Message-ID: <106085.r598330954@nixpkgs.nixlore.dev>
In-Reply-To: <106085@nixpkgs.nixlore.dev>
References: <106085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106085#pullrequestreview-598330954
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Removing `setupHook` all together does indeed work now, so should probably do that.
