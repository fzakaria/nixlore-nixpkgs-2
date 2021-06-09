From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journald: log nixos-version in entries
Date: Wed, 09 Jun 2021 13:02:55 +0000
Message-ID: <106081.c857675303@nixpkgs.nixlore.dev>
In-Reply-To: <106081@nixpkgs.nixlore.dev>
References: <106081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106081#issuecomment-857675303
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm not convinced this is a good idea. Other distros also don't log their `/etc/os-release` in every journal field.
