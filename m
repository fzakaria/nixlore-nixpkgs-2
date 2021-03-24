From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmlschema: 1.4.1 -> 1.5.3
Date: Wed, 24 Mar 2021 08:36:59 +0000
Message-ID: <117445.r619445745@nixpkgs.nixlore.dev>
In-Reply-To: <117445@nixpkgs.nixlore.dev>
References: <117445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117445#pullrequestreview-619445745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You should remove `postPatch` and switch to `pytestCheckHook`.
