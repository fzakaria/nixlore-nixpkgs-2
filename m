From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: avoid testing DES-encrypted passwords
Date: Sun, 19 Mar 2023 14:08:38 +0000
Message-ID: <222022.c1475271828@nixpkgs.nixlore.dev>
In-Reply-To: <222022@nixpkgs.nixlore.dev>
References: <222022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222022#issuecomment-1475271828
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dovecot maintainers should confirm that dropping DES support here shouldn't cause trouble in practice: @fpletz, @globin, @ajs124.
