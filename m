From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsrt: init at 20210918
Date: Wed, 05 Oct 2022 13:22:18 +0000
Message-ID: <194571.c1268427604@nixpkgs.nixlore.dev>
In-Reply-To: <194571@nixpkgs.nixlore.dev>
References: <194571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194571#issuecomment-1268427604
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does obs-studio really require this? I'd assume obs wants [`srt`](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/libraries/srt/default.nix#L32), the "secure, reliable, transport" instead.
