From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Collabora Online Development Edition & Nextcloud support
Date: Mon, 04 Mar 2024 14:13:19 +0000
Message-ID: <218878.c1976673740@nixpkgs.nixlore.dev>
In-Reply-To: <218878@nixpkgs.nixlore.dev>
References: <218878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218878#issuecomment-1976673740
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress is mostly stalled:
https://github.com/EricTheMagician/nixpkgs/tree/collabora

I've managed to package it up, but the service it self doesn't work because COOL will run each user instance in a chroot environment and I've been stalled on that front.
