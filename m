From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btcpayserver: 1.0.7.2 -> 1.1.1
Date: Tue, 04 May 2021 13:08:12 +0000
Message-ID: <121680.c831927927@nixpkgs.nixlore.dev>
In-Reply-To: <121680@nixpkgs.nixlore.dev>
References: <121680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121680#issuecomment-831927927
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for finding the bug! 
[Here's](https://github.com/erikarvstedt/nixpkgs/commits/btcpayserver-1.1.0-ea) a slightly better fix which enables relative path handling in `create-deps.sh`. Also, `nbxplorer: 2.1.49 -> 2.1.51`.
