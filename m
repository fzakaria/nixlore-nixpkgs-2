From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plantuml-server 1.2021.12 -> 1.2022.2
Date: Wed, 09 Mar 2022 14:07:52 +0000
Message-ID: <163431.c1062957134@nixpkgs.nixlore.dev>
In-Reply-To: <163431@nixpkgs.nixlore.dev>
References: <163431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163431#issuecomment-1062957134
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about changing in the `nativeBuildInputs`:  `jdk8_headless` in `jdk17_headless` ? Can you give it a try ?

Also, is there any kind of documentation that says what is the required version of the JDK for this?
