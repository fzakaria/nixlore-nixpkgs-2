From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains IDEs with plugins?
Date: Tue, 13 Sep 2022 19:54:32 +0000
Message-ID: <189183.c1245888680@nixpkgs.nixlore.dev>
In-Reply-To: <189183@nixpkgs.nixlore.dev>
References: <189183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189183#issuecomment-1245888680
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so turns out theres just a `plugins` directory, and all you have to do is copy the .jar or extract the .zip in there. Would it be better to symlink unzipped versions or extract/copy them at build?
