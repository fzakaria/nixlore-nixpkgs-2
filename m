From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam: Verify /etc/pam.d/* file contents
Date: Thu, 18 Nov 2021 10:39:00 +0000
Message-ID: <146467.c972743535@nixpkgs.nixlore.dev>
In-Reply-To: <146467@nixpkgs.nixlore.dev>
References: <146467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146467#issuecomment-972743535
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theres a existing test that uses grep to check the file contents https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/pam-u2f.nix

might be useful https://github.com/pbrezina/pam-test
