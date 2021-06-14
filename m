From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmce: 21.0.0 -> 21.2.0
Date: Mon, 14 Jun 2021 16:43:33 +0000
Message-ID: <120072.c860830124@nixpkgs.nixlore.dev>
In-Reply-To: <120072@nixpkgs.nixlore.dev>
References: <120072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120072#issuecomment-860830124
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada I'm having issues on the current graalvmce derivation arch, we need to remove the macos support on graalvmce8, but this derivation uses a generic approach, we need to think in a better way to organize that
