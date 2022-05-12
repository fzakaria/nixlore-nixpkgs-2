From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adlplug,opnplug: patch JUCE to fix build on Darwin
Date: Thu, 12 May 2022 20:18:26 +0000
Message-ID: <172737.c1125386599@nixpkgs.nixlore.dev>
In-Reply-To: <172737@nixpkgs.nixlore.dev>
References: <172737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172737#issuecomment-1125386599
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry for the duplicated effort but I pushed a PR earlier that bumps those packages & fixes linking problems: https://github.com/NixOS/nixpkgs/pull/172702. It's a draft because I don't know where AU plugins are supposed to go on Darwin, but lemme just install them *somewhere* and un-draft it.
