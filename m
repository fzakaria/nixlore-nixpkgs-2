From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dhcpcd: 8.1.4 -> 9.4.1, module updates, enable privsep
Date: Sun, 26 Dec 2021 06:57:10 +0000
Message-ID: <147516.c1001114955@nixpkgs.nixlore.dev>
In-Reply-To: <147516@nixpkgs.nixlore.dev>
References: <147516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147516#issuecomment-1001114955
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit 8072ee22f2c8bbe7c2120ab9bd605de4560cf905 is causing me issues with dhcp, every few seconds my dhcp lease seems to be refreshing and i lose connection
