From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 4.3.1 -> 4.4.0
Date: Mon, 06 Feb 2023 08:46:28 +0000
Message-ID: <214072.c1418714464@nixpkgs.nixlore.dev>
In-Reply-To: <214072@nixpkgs.nixlore.dev>
References: <214072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214072#issuecomment-1418714464
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Introduce Quadlet, a new systemd-generator that easily writes and maintains systemd services using Podman.

Leaving this for a future PR, needs some paths set at build time which doesn't really work with how we currently package it.
