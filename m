From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: configure mailboxes for all processes
Date: Sat, 03 Oct 2020 12:46:37 +0000
Message-ID: <93201.c703098235@nixpkgs.nixlore.dev>
In-Reply-To: <93201@nixpkgs.nixlore.dev>
References: <93201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93201#issuecomment-703098235
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `services.dovecot2.mailboxes` option is not set by default, so this shouldn't affect too many people.
