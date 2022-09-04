From: "mveytsman" <mveytsman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_14: init at 1.14.0
Date: Sun, 04 Sep 2022 16:21:39 +0000
Message-ID: <189355.c1236373488@nixpkgs.nixlore.dev>
In-Reply-To: <189355@nixpkgs.nixlore.dev>
References: <189355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189355#issuecomment-1236373488
X-GitHub-Login: mveytsman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW plemora is depending on their own [fork](https://git.pleroma.social/pleroma/elixir-libraries/prometheus.ex/) of `prometheus_ex`. The mainline repo compiles fine in Elixir 1.14.0. 

I tried pinging someone who I think is a maintainer of the fork here: https://github.com/deadtrickster/prometheus.ex/issues/48
