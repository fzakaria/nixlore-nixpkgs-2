From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: enable libpkix build
Date: Thu, 30 Jul 2020 07:21:55 +0000
Message-ID: <94188.r458144770@nixpkgs.nixlore.dev>
In-Reply-To: <94188@nixpkgs.nixlore.dev>
References: <94188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94188#pullrequestreview-458144770
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK, I hope it will be fine.  And this PR certainly seems to be a significant improvement anyway.

- libnsspem seems typically [packaged separately](https://repology.org/project/nss-pem/versions)
- the smime tool doesn't seem even packaged for Debian/Ubuntu

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
