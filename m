From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.63.0 -> 1.63.1
Date: Wed, 15 Dec 2021 04:47:04 +0000
Message-ID: <150796.c994288996@nixpkgs.nixlore.dev>
In-Reply-To: <150796@nixpkgs.nixlore.dev>
References: <150796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150796#issuecomment-994288996
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am merging this because 1.63.1 fixes [CVE-2021-43891](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2021-43891) and I think the wayland NixOS test issue on aarch64-linux (?) isn't related to the 1.63.0 -> 1.63.1 update.
