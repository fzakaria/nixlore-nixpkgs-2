From: "endeavour" <endeavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 15 Feb 2026 15:19:40 +0000
Message-ID: <216245.c3904669017@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3904669017
X-GitHub-Login: endeavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use this but greetd requires both a password and the facial recognition to login. I don't really need this level of security on my home desktop. I have 'security.pam.services.greetyd.howdy.control = "sufficient"' - am I missing something?
