From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add pythonPackages.csv-diff and dependencies
Date: Mon, 22 Nov 2021 13:19:17 +0000
Message-ID: <146990.r812519159@nixpkgs.nixlore.dev>
In-Reply-To: <146990@nixpkgs.nixlore.dev>
References: <146990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146990#pullrequestreview-812519159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nit: ``meta.maintainer`` should be single line and ``meta = with lib; [`` would remove some lib duplication.
