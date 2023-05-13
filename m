From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: unstable-2023-01-31 -> unstable-2023-05-13
Date: Sat, 13 May 2023 06:30:29 +0000
Message-ID: <231609.c1546542989@nixpkgs.nixlore.dev>
In-Reply-To: <231609@nixpkgs.nixlore.dev>
References: <231609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231609#issuecomment-1546542989
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you borrowed my code from https://github.com/YellowOnion/nur-bcachefs I haven't tried updating it in a while, been busy with other stuff, and the code base was a mine field for bugs recently. Is there anything specific you want me to look at?

Were my mount-wrapper changes merged in nixos module? root fs won't mount with the new rust stuff without that.
