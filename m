From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mizani: add missing dependency
Date: Sat, 01 Jan 2022 21:45:17 +0000
Message-ID: <153096.r842362385@nixpkgs.nixlore.dev>
In-Reply-To: <153096@nixpkgs.nixlore.dev>
References: <153096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153096#pullrequestreview-842362385
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why is this breaking now? `src` hasn't changed and the tests all passed when I packaged it originally. These changes LGTM except I don't understand why it's only breaking now.
