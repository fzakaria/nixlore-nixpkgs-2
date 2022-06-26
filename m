From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boulder: release-2022-05-31 -> release-2022-06-21
Date: Sun, 26 Jun 2022 20:19:38 +0000
Message-ID: <179162.c1166635108@nixpkgs.nixlore.dev>
In-Reply-To: <179162@nixpkgs.nixlore.dev>
References: <179162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179162#issuecomment-1166635108
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on Darwin. Maybe it is the case of a `meta.broken = stdenv.isDarwin;`?
