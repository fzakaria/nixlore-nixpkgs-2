From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.5.1 -> 0.6.5
Date: Wed, 11 May 2022 16:06:09 +0000
Message-ID: <157923.c1123970685@nixpkgs.nixlore.dev>
In-Reply-To: <157923@nixpkgs.nixlore.dev>
References: <157923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157923#issuecomment-1123970685
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> connection string urls [...] The config then seems to be asking for some reduction

FWIW [upstream now supports `global.connection_string`](https://matrix-org.github.io/dendrite/installation/configuration#global-connection-pool-monolith-with-a-single-postgresql-database-only).
