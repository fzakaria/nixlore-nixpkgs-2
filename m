From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openldap: fix build if openssl or cyrus_sasl are overridden to null, add flag for cyrus_sasl, require openssl
Date: Thu, 14 Jan 2021 22:33:15 +0000
Message-ID: <108046.c760517901@nixpkgs.nixlore.dev>
In-Reply-To: <108046@nixpkgs.nixlore.dev>
References: <108046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108046#issuecomment-760517901
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we add a flag for this? Overwriting an input with null is not that nice.

Sure.
