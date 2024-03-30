From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Helix additional language config fails because it cannot write to nix store
Date: Sat, 30 Mar 2024 14:57:35 +0000
Message-ID: <217860.c2028096427@nixpkgs.nixlore.dev>
In-Reply-To: <217860@nixpkgs.nixlore.dev>
References: <217860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217860#issuecomment-2028096427
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hx --grammar fetch` is working for me on x86_64-linux and aarch64-darwin; it looks like a fix was merged in the issues you linked. @aldafu can you confirm and if so close?
