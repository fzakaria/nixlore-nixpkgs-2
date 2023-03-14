From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-22.11] tailscale 1.32.3 -> 1.36.2
Date: Tue, 14 Mar 2023 11:46:32 +0000
Message-ID: <220127.c1467949665@nixpkgs.nixlore.dev>
In-Reply-To: <220127@nixpkgs.nixlore.dev>
References: <220127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220127#issuecomment-1467949665
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to acceptable criteria for backports ([21.7.4.3. Acceptable backport criteria](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches)), this can be considered as a client which require to be up-to-date regardless.

Therefore, I am okay with merging it as-is, except if Tailscale team says otherwise, cc @danderson @Xe ?
