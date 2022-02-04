From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.43 -> 0.3.45
Date: Fri, 04 Feb 2022 12:58:44 +0000
Message-ID: <157039.c1029963957@nixpkgs.nixlore.dev>
In-Reply-To: <157039@nixpkgs.nixlore.dev>
References: <157039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157039#issuecomment-1029963957
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhh why does ofborg try to run passthru tests on darwin when the derivation has `platforms = linux`
