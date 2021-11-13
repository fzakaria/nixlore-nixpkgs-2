From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: remove fallocate and use dd as the main swap creation method
Date: Sat, 13 Nov 2021 15:19:46 +0000
Message-ID: <145758.c968084700@nixpkgs.nixlore.dev>
In-Reply-To: <145758@nixpkgs.nixlore.dev>
References: <145758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145758#issuecomment-968084700
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, do we need a release notes entry? It seems a simple bug fix, but maybe it would be good so users that hit this bug in the past is informed that the bug is fixed (maybe the closed issue will be sufficient too).
