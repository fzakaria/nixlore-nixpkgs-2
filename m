From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authenticator: init at 4.0.3
Date: Mon, 03 May 2021 00:03:54 +0000
Message-ID: <121542.c830930825@nixpkgs.nixlore.dev>
In-Reply-To: <121542@nixpkgs.nixlore.dev>
References: <121542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121542#issuecomment-830930825
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when i click the + in the program, it crashes

I had the same issue at first but with the override `gst-plugins-good` it should work. I don't know if nix-shell messes that up.
