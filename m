From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] tor-browser: disable hardening by default (#93154)
Date: Fri, 28 Aug 2020 10:27:30 +0000
Message-ID: <95688.c682451464@nixpkgs.nixlore.dev>
In-Reply-To: <95688@nixpkgs.nixlore.dev>
References: <95688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95688#issuecomment-682451464
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

just built and run this with `nixpkgs review`. It successfully fixes #95665 and continues to work fine for all other tested sites as well.

(sorry again for taking so long, I didn't notice this wasn't merged right away)
