From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [darwin] rustPlatform.buildRustPackage: do not add libiconv to buildInputs
Date: Sat, 08 May 2021 20:00:35 +0000
Message-ID: <122231.c835491825@nixpkgs.nixlore.dev>
In-Reply-To: <122231@nixpkgs.nixlore.dev>
References: <122231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122231#issuecomment-835491825
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try testing this on darwin -- do you have a particular subset set of packages to test that you know are relevant? FWIW I've been using https://github.com/jtojnar/nixpkgs-fastmac, in addition to the mac in my closet. It seems to work pretty well.
