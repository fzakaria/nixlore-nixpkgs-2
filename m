From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: module options to modify entry classes
Date: Thu, 31 Mar 2022 12:37:35 +0000
Message-ID: <161272.c1084524944@nixpkgs.nixlore.dev>
In-Reply-To: <161272@nixpkgs.nixlore.dev>
References: <161272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161272#issuecomment-1084524944
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing in `aarch64-linux`. The error doesn't seem related to the PR but I want someone to confirm first (for example, running the tests on `master` and reproducing the same error). Because otherwise we may have folks with broken systems after this PR is merged.
