From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: 22.12 -> 23.03
Date: Mon, 03 Apr 2023 19:04:06 +0000
Message-ID: <224062.c1494828758@nixpkgs.nixlore.dev>
In-Reply-To: <224062@nixpkgs.nixlore.dev>
References: <224062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224062#issuecomment-1494828758
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably use Cargo.lock as in #224397, as mentioned here https://nixos.org/manual/nixpkgs/unstable/#compiling-rust-applications-with-cargo. We could either use the mentioned PR I made yesterday or add the changes here.
