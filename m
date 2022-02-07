From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.6.4 -> 3.7.0
Date: Mon, 07 Feb 2022 23:42:44 +0000
Message-ID: <158423.r875371255@nixpkgs.nixlore.dev>
In-Reply-To: <158423@nixpkgs.nixlore.dev>
References: <158423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158423#pullrequestreview-875371255
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` reveals no new failures, nixos x86_64 & aarch64.

`nixosTests.dovecot` `nixosTests.postfix` `nixosTests.postfix-raise-smtpd-tls-security-level` `nixosTests.rspamd.postfixIntegration` pass, x86_64

Reviewed-by: risicle <risicle@users.noreply.github.com>
