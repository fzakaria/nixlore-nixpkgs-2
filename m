From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javaPackages.compiler.openjdk15: fix eval
Date: Wed, 05 Apr 2023 09:33:28 +0000
Message-ID: <224673.r1372525823@nixpkgs.nixlore.dev>
In-Reply-To: <224673@nixpkgs.nixlore.dev>
References: <224673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224673#pullrequestreview-1372525823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we simplify this with lib.versions.major?
