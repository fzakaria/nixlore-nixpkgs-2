From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: add a notice to the citation notice
Date: Thu, 21 Jul 2022 04:26:23 +0000
Message-ID: <182188.c1191023737@nixpkgs.nixlore.dev>
In-Reply-To: <182188@nixpkgs.nixlore.dev>
References: <182188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182188#issuecomment-1191023737
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in the previous issue, I am not comfortable with doing this by default. It can be an option as currently exposed in parallel-full (https://github.com/tomberek/nixpkgs/blob/master/pkgs/tools/misc/parallel/wrapper.nix), but should not be blanket patched or wrapped out of existence.
