From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.41.1 -> 0.41.2
Date: Fri, 18 Feb 2022 07:06:46 +0000
Message-ID: <160564.r886895771@nixpkgs.nixlore.dev>
In-Reply-To: <160564@nixpkgs.nixlore.dev>
References: <160564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160564#pullrequestreview-886895771
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

./results/dnsproxy/bin/dnsproxy -u 1.1.1.1 -p 5678
2022/02/18 15:06:17 [info] Starting dnsproxy 0.41.2
2022/02/18 15:06:17 [info] Starting the DNS proxy server
2022/02/18 15:06:17 [info] Creating the UDP server socket
2022/02/18 15:06:17 [info] Listening to udp://[::]:5678
2022/02/18 15:06:17 [info] Creating a TCP server socket
2022/02/18 15:06:17 [info] Listening to tcp://[::]:5678
2022/02/18 15:06:17 [info] Entering the UDP listener loop on [::]:5678
2022/02/18 15:06:17 [info] Entering the tcp listener loop on [::]:5678

Reviewed-by: contrun <contrun@users.noreply.github.com>
