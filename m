From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 111: gradle-6.9.2: 1 advisory [7.5]
Date: Fri, 18 Feb 2022 16:27:30 +0000
Message-ID: <160654.c1044791309@nixpkgs.nixlore.dev>
In-Reply-To: <160654@nixpkgs.nixlore.dev>
References: <160654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160654#issuecomment-1044791309
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An unaffected version is packaged (see #159226), so users could switch to `gradle_7`. As far as I see, there is no Gradle release with major version 6 that fixes this issue, so referring to Gradle 7 seems reasonable to me...
