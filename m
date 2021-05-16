From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Ensure certs are always protected
Date: Sun, 16 May 2021 16:55:52 +0000
Message-ID: <121750.c841844194@nixpkgs.nixlore.dev>
In-Reply-To: <121750@nixpkgs.nixlore.dev>
References: <121750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121750#issuecomment-841844194
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as draft as I forgot about #106603 and the umask must stay as 0022 for the renewal service
