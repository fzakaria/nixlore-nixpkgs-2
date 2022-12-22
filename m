From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gradle`'s toolchain support does not work with IntelliJ IDEA
Date: Thu, 22 Dec 2022 16:47:20 +0000
Message-ID: <207153.c1363088746@nixpkgs.nixlore.dev>
In-Reply-To: <207153@nixpkgs.nixlore.dev>
References: <207153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207153#issuecomment-1363088746
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lorenzleutgeb I think it may be good add a few tests to the Gradle packages (version test + a test case for toolchains for relevant versions), does that sound good to you? I'm already doing that locally to make sure that what I did works correctly, but I'm wondering if I should also include them in the upcoming PR.
