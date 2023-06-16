From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: eliminate duplicate gnu-config in extraNativeBuildInputs
Date: Fri, 16 Jun 2023 10:46:32 +0000
Message-ID: <238072.c1594484363@nixpkgs.nixlore.dev>
In-Reply-To: <238072@nixpkgs.nixlore.dev>
References: <238072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238072#issuecomment-1594484363
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build stdenv stdenv.passthru.tests
