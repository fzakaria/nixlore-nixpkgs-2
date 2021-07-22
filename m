From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.38.2 -> 0.38.3
Date: Thu, 22 Jul 2021 01:30:59 +0000
Message-ID: <130917.r712306511@nixpkgs.nixlore.dev>
In-Reply-To: <130917@nixpkgs.nixlore.dev>
References: <130917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130917#pullrequestreview-712306511
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

./results/dnsproxy/bin/dnsproxy -u 1.1.1.1 -p 5678
2021/07/22 09:30:36 [info] Starting the DNS proxy
2021/07/22 09:30:36 [info] Starting the DNS proxy server
2021/07/22 09:30:36 [info] Creating the UDP server socket
2021/07/22 09:30:36 [info] Listening to udp://[::]:5678
2021/07/22 09:30:36 [info] Creating a TCP server socket
2021/07/22 09:30:36 [info] Listening to tcp://[::]:5678
2021/07/22 09:30:36 [info] Entering the UDP listener loop on [::]:5678
2021/07/22 09:30:36 [info] Entering the tcp listener loop on [::]:5678

Reviewed-by: contrun <contrun@users.noreply.github.com>
