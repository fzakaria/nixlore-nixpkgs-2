From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedora-coreos-config-transpiler: use upstream vendor
Date: Sun, 19 Jul 2020 18:29:21 +0000
Message-ID: <93392.c660687635@nixpkgs.nixlore.dev>
In-Reply-To: <93392@nixpkgs.nixlore.dev>
References: <93392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93392#issuecomment-660687635
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As upstream has a /vendor checked in to their repo vendorSha256 = null should be sufficient, deleteVendor isn't needed unless the deps are incomplete/broken.

Ah, I see, thanks for the clarification!
