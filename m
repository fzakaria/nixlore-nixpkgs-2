From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] element-*: 1.9.2 -> 1.9.7
Date: Tue, 14 Dec 2021 07:37:33 +0000
Message-ID: <150589.c993241292@nixpkgs.nixlore.dev>
In-Reply-To: <150589@nixpkgs.nixlore.dev>
References: <150589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150589#issuecomment-993241292
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x4A6F is right, the pin.json is a new file here and nowhere used, back then the hashes were in the corresponding nix files, so this change has no effect.
