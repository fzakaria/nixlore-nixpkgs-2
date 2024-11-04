From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize "Mavenization" for all Gradle Builds
Date: Mon, 04 Nov 2024 06:50:17 +0000
Message-ID: <151524.c2453932880@nixpkgs.nixlore.dev>
In-Reply-To: <151524@nixpkgs.nixlore.dev>
References: <151524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151524#issuecomment-2453932880
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does this entail?

See https://github.com/NixOS/nixpkgs/commit/5aa611e4d0c22a30f10790fbaa708471b63783fb for example. I think all uses of this horribly unreproducible pattern were replaced by mitmCache.
