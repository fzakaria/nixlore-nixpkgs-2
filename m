From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] rustc: add patch for CVE-2022-21658
Date: Thu, 20 Jan 2022 19:20:09 +0000
Message-ID: <155880.c1017842558@nixpkgs.nixlore.dev>
In-Reply-To: <155880@nixpkgs.nixlore.dev>
References: <155880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155880#issuecomment-1017842558
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another patch has been added in https://github.com/rust-lang/wg-security-response/commit/460b729d0835b8bf72d2ec8314978760c2e6aba4 though it's for some fairly obscure platforms (though I guess people could be cross-compiling for them from nixos)
