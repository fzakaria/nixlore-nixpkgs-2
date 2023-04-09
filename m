From: "binarydigitz01" <binarydigitz01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minetest: 5.6.1 -> 5.7.0
Date: Sun, 09 Apr 2023 07:38:26 +0000
Message-ID: <225380.c1501063657@nixpkgs.nixlore.dev>
In-Reply-To: <225380@nixpkgs.nixlore.dev>
References: <225380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225380#issuecomment-1501063657
X-GitHub-Login: binarydigitz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errors are due to incompatible IrrlichtMt versions, as stated before  https://github.com/NixOS/nixpkgs/pull/209556 should be first merged.... The current version (5.6.1) of minetest is incompatible with the latest version of IrrlichtMt, so updating both should be done together.
