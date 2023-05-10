From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector: 0.76.1 -> 0.77.0
Date: Wed, 10 May 2023 08:13:50 +0000
Message-ID: <230836.c1541549776@nixpkgs.nixlore.dev>
In-Reply-To: <230836@nixpkgs.nixlore.dev>
References: <230836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230836#issuecomment-1541549776
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can repro the darwin failure locally. Do you have access to an `aarch64-darwin` machine to debug and fix the failure? If not no problem since it was broken in a previous upgrade, we can fix it up in a separate PR.

Sure I'll remove the ZHF reference and start a 2nd PR

As a note are you able to build upstream fine or is it an upstream issue?
