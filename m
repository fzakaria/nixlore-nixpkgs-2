From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: 11 -> 16 on Darwin and Linux
Date: Sun, 03 Sep 2023 11:38:50 +0000
Message-ID: <241692.c1704248419@nixpkgs.nixlore.dev>
In-Reply-To: <241692@nixpkgs.nixlore.dev>
References: <241692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1704248419
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which darwin platform do you prefer for the testing jobset?

x86_64-darwin. Of the PRs I’ve opened, most of the ones for architecture-specific issues were for x86_64. #253040 might have been the first one with a fix for aarch64-darwin.
