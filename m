From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] home-assistant: 2021.6.6 -> 2021.7.0
Date: Tue, 13 Jul 2021 22:23:40 +0000
Message-ID: <129644.c879445799@nixpkgs.nixlore.dev>
In-Reply-To: <129644@nixpkgs.nixlore.dev>
References: <129644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129644#issuecomment-879445799
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great, but we need to fix the tests first. I need to know why all these components are now trying to join a multicast group. If you could invest time to dig into the hass codebase that'd be great. I can't make heads or tails of it.
