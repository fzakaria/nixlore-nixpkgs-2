From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: let overrideAttrs accept attrset OR function
Date: Thu, 22 Jun 2023 09:37:24 +0000
Message-ID: <239005.c1602324384@nixpkgs.nixlore.dev>
In-Reply-To: <239005@nixpkgs.nixlore.dev>
References: <239005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239005#issuecomment-1602324384
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice to have a test case, e.g. in pkgs/test/overriding.nix by making room for a second, independent test case, or just add to the stdenv test (although that's a bit of a separate concern imo).
