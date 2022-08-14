From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add option to influence override strategies in systemd units
Date: Sun, 14 Aug 2022 02:48:05 +0000
Message-ID: <186314.c1214272940@nixpkgs.nixlore.dev>
In-Reply-To: <186314@nixpkgs.nixlore.dev>
References: <186314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186314#issuecomment-1214272940
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool idea. After a quick look the implementation looks fine to me. Maybe a nitpick but can we change the option name? `systemdRepresentation` is a bit of a mouthful and the `systemd` part seems redundant.

My suggestion for a better name?

🤷‍♂️
