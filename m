From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 0.10.1 -> 1.0.0 (fixes CVE-2021-3028)
Date: Sun, 17 Jan 2021 14:42:12 +0000
Message-ID: <109569.c761823316@nixpkgs.nixlore.dev>
In-Reply-To: <109569@nixpkgs.nixlore.dev>
References: <109569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109569#issuecomment-761823316
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 PS: I noticed that the old value in `sha256 = "0b0zdq7d7k7f6p3wwc799347fraphbr20rxd1ysnc4xi1cj4wpmi";` is not a hex-digest SHA256 and that the Googling for it gives me things mentioning tool nix-hash and base32 but not a description of how to rebuild that hash on a non-nixOS system. I don't have nix-hash around so I'll need help here or someone taking over. Thank you!
