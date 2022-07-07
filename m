From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use system Freetype and Harfbuzz for OpenJDK 11-17
Date: Thu, 07 Jul 2022 12:34:31 +0000
Message-ID: <179058.c1177540447@nixpkgs.nixlore.dev>
In-Reply-To: <179058@nixpkgs.nixlore.dev>
References: <179058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179058#issuecomment-1177540447
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build javaPackages.compiler.openjdk11 javaPackages.compiler.openjdk11_headless javaPackages.compiler.openjdk12 javaPackages.compiler.openjdk12_headless javaPackages.compiler.openjdk13 javaPackages.compiler.openjdk13_headless javaPackages.compiler.openjdk14 javaPackages.compiler.openjdk14_headless javaPackages.compiler.openjdk15 javaPackages.compiler.openjdk15_headless javaPackages.compiler.openjdk16 javaPackages.compiler.openjdk16_headless javaPackages.compiler.openjdk17 javaPackages.compiler.openjdk17_headless
