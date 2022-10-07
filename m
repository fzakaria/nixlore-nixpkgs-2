From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Jetbrains plugins
Date: Fri, 07 Oct 2022 08:09:47 +0000
Message-ID: <191341.c1271264646@nixpkgs.nixlore.dev>
In-Reply-To: <191341@nixpkgs.nixlore.dev>
References: <191341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191341#issuecomment-1271264646
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @GenericNerdyUsername and @rien, thank you for the PR and copilot code!! I've applied it already with overlay based on:

1. https://github.com/rien/nixos-config/blob/3c97851e1874c6a05b5d459a858bb1591bf45f54/modules/intellij.nix#L33-L104 and
2. https://discourse.nixos.org/t/clion-github-copilot-fails-to-login/22197/4?u=ktor

To install GitHub copilot for idea-ultimate and it works like a charm! :)

Here is the overlay: https://github.com/ktor/nixos/commit/35f4071faab696b2a4d86643726c9dd3e4293964
