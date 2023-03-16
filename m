From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: fix allow_reboot
Date: Thu, 16 Mar 2023 00:54:39 +0000
Message-ID: <221251.c1471107791@nixpkgs.nixlore.dev>
In-Reply-To: <221251@nixpkgs.nixlore.dev>
References: <221251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221251#issuecomment-1471107791
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

64a4ae6f37de056eb0aa3b4eb00dc47570910823 is a proposal for moving `allow_reboot` from a `Machine` state to a `Machine.start()` parameter.
