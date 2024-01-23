From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 23 Jan 2024 08:25:01 +0000
Message-ID: <225743.c1905537524@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1905537524
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here. The camera gets detected, but no video stream is playing.

I assume there's another regression that sneaked in in the meantime.

~@andresilva does it work for you on current nixos-unstable (612f97239e2cc474c13c9dafa0df378058c5ad8d)?~ ah, I see you mentioned it's regressed with 6.7 kernel, but works with 6.6 on your side.
