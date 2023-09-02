From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mona-sans: 1.0 -> 1.0.1
Date: Sat, 02 Sep 2023 15:24:00 +0000
Message-ID: <252958.c1703862467@nixpkgs.nixlore.dev>
In-Reply-To: <252958@nixpkgs.nixlore.dev>
References: <252958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252958#issuecomment-1703862467
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think you could remove the `rec` keyword and use `finalAttrs` pattern?
