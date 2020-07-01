From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: add option for configuring OpenLDAP package to use
Date: Wed, 01 Jul 2020 19:45:39 +0000
Message-ID: <91963.r441148684@nixpkgs.nixlore.dev>
In-Reply-To: <91963@nixpkgs.nixlore.dev>
References: <91963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91963#pullrequestreview-441148684
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems reasonable overall, but I'd really like the documentation to be very clear here what this option does, because it's not like there are multiple openldap packages (like specific versions or open/closed source alternatives) in standard nixpkgs so this might confuse some people.
