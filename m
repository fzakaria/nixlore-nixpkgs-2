From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] epgstation: 1.7.5 -> 2.6.20
Date: Sun, 13 Feb 2022 17:19:39 +0000
Message-ID: <159865.c1038275498@nixpkgs.nixlore.dev>
In-Reply-To: <159865@nixpkgs.nixlore.dev>
References: <159865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159865#issuecomment-1038275498
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a commit to fix the failing build for the NixOS manual.

The EditorConfig check is failing too, but it's complaining about an auto-generated file, so I assume it's safe to ignore that.
