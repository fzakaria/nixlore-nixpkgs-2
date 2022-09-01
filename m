From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains IDEs with plugins?
Date: Thu, 01 Sep 2022 04:17:01 +0000
Message-ID: <189183.c1233719545@nixpkgs.nixlore.dev>
In-Reply-To: <189183@nixpkgs.nixlore.dev>
References: <189183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189183#issuecomment-1233719545
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering plugins, I think we can look at what vscode packages do. There are 3 versions of them: without plugin support, with FHS environment which allows imperative installation of plugins, and fully declarative variant.
