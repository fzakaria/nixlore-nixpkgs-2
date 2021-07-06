From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avro-cpp: 1.8.2 -> 1.10.2
Date: Tue, 06 Jul 2021 18:54:23 +0000
Message-ID: <129416.c875004042@nixpkgs.nixlore.dev>
In-Reply-To: <129416@nixpkgs.nixlore.dev>
References: <129416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129416#issuecomment-875004042
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This bump breaks libserdes.

Maybe we can apply https://github.com/confluentinc/libserdes/pull/17 as a patch to `libserdes`.
