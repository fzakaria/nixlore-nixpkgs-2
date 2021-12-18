From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helvum: 0.3.1 -> 0.3.2
Date: Sat, 18 Dec 2021 15:46:38 +0000
Message-ID: <150157.c997220647@nixpkgs.nixlore.dev>
In-Reply-To: <150157@nixpkgs.nixlore.dev>
References: <150157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150157#issuecomment-997220647
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jansol it needs `gtk3` for `gtk-update-icon-cache`. I couldn't find it in the `gtk4` package.

I think we can use `gtk4-update-icon-cache`, maybe open an issue or PR upstream?
