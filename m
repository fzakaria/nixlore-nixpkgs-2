From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Mon, 17 Oct 2022 20:54:33 +0000
Message-ID: <194479.c1281482823@nixpkgs.nixlore.dev>
In-Reply-To: <194479@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#issuecomment-1281482823
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@patrickaldis You use an [overlay](https://nixos.org/manual/nixpkgs/stable/#chap-overlays) and `qutebrowser.override { ... }`.
