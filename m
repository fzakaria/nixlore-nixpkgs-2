From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-22.11] pipewire: fix pipewire-rs builds
Date: Wed, 22 Feb 2023 15:24:15 +0000
Message-ID: <217105.c1440250176@nixpkgs.nixlore.dev>
In-Reply-To: <217105@nixpkgs.nixlore.dev>
References: <217105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217105#issuecomment-1440250176
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get that, but I also don't know if this is particularly relevant here. These are internal Pipewire APIs that are not really considered stable by upstream, and they have very few consumers.
