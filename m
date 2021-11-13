From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: fix writeRust on darwin
Date: Sat, 13 Nov 2021 04:39:12 +0000
Message-ID: <145704.c967779575@nixpkgs.nixlore.dev>
In-Reply-To: <145704@nixpkgs.nixlore.dev>
References: <145704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145704#issuecomment-967779575
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, `nix-build -A tests.writers` builds successfully.
