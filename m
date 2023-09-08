From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudo, nixosTests.sudo: refresh set of maintainers
Date: Fri, 08 Sep 2023 13:08:47 +0000
Message-ID: <254029.c1711646157@nixpkgs.nixlore.dev>
In-Reply-To: <254029@nixpkgs.nixlore.dev>
References: <254029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254029#issuecomment-1711646157
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with this change. I initially wrote the tests to support the sudo `extraRules` attribute, and while I'm positively surprised that this still seems to work just fine, I don't have the capacity to actively maintain this infrastructure right now. Thanks @delroth for taking this on!
