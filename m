From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] openjdk*: disable JavaFX by default; openjfx*: add with{Media,Webkit} options and remove gtk2
Date: Fri, 03 Feb 2023 20:45:52 +0000
Message-ID: <206643.c1416385470@nixpkgs.nixlore.dev>
In-Reply-To: <206643@nixpkgs.nixlore.dev>
References: <206643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206643#issuecomment-1416385470
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build openjdk8 openjdk11 openjdk17 openjdk19 openjfx11 openjfx17 javaPackages.openjfx19
