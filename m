From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] atuin: 12.0.0 -> 13.0.1
Date: Fri, 03 Mar 2023 21:21:34 +0000
Message-ID: <218841.c1454145920@nixpkgs.nixlore.dev>
In-Reply-To: <218841@nixpkgs.nixlore.dev>
References: <218841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218841#issuecomment-1454145920
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from bumping the version, this PR introduces a dependency on `xvfb-run`, which breaks Darwin support.
