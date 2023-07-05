From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Remove cargoSha256 attribute
Date: Wed, 05 Jul 2023 13:34:39 +0000
Message-ID: <241408.c1621771889@nixpkgs.nixlore.dev>
In-Reply-To: <241408@nixpkgs.nixlore.dev>
References: <241408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241408#issuecomment-1621771889
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm ok with requiring usage of `cargoHash` instead of `cargoSha256` in newly added Rust packages, but I don't think actively changing existing packages is worth the time.
