From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: Drop python3Minimal
Date: Mon, 13 Jun 2022 18:03:18 +0000
Message-ID: <177541.c1154220375@nixpkgs.nixlore.dev>
In-Reply-To: <177541@nixpkgs.nixlore.dev>
References: <177541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177541#issuecomment-1154220375
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on bootstrapped-pip:
@ofborg python39.pkgs.wheel python310.pkgs.wheel
