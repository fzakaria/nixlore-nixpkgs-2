From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haskell shell completion
Date: Sat, 12 Dec 2020 14:27:47 +0000
Message-ID: <106591.c743763957@nixpkgs.nixlore.dev>
In-Reply-To: <106591@nixpkgs.nixlore.dev>
References: <106591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106591#issuecomment-743763957
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I had a discussion about that with peti last friday. It's exactly for the reason you say. We are brainstorming right now about redesigning the process (something which we really want to hear your opinion about, btw. we‘d like to schedule a meeting as soon as we get to it), one longterm goal might be to migrate all those overrides into nixpkgs and having tooling that can generate derivations will taking overrides defined in nixpkgs into account.
