From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_14: init at 1.14.0
Date: Sun, 04 Sep 2022 16:23:32 +0000
Message-ID: <189355.c1236373780@nixpkgs.nixlore.dev>
In-Reply-To: <189355@nixpkgs.nixlore.dev>
References: <189355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189355#issuecomment-1236373780
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just patch it to use mainline until upstream fixes it?

On Sun, 4 Sep, 2022, 21:51 Max Veytsman, ***@***.***> wrote:

> FWIW plemora is depending on their own fork
> <https://git.pleroma.social/pleroma/elixir-libraries/prometheus.ex/> of
> prometheus_ex. The mainline repo compiles fine in Elixir 1.14.0.
>
> I tried pinging someone what I think is a maintainer of the fork here:
> deadtrickster/prometheus.ex#48
> <https://github.com/deadtrickster/prometheus.ex/issues/48>
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/189355#issuecomment-1236373488>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AFZBOULX7AIDI4QAYPCHPLLV4TEB5ANCNFSM6AAAAAAQCYENSE>
> .
> You are receiving this because you are subscribed to this thread.Message
> ID: ***@***.***>
>
