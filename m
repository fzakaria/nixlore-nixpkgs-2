From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/security/rngd: Disable by default
Date: Wed, 26 Aug 2020 09:37:06 +0000
Message-ID: <96092.c680772871@nixpkgs.nixlore.dev>
In-Reply-To: <96092@nixpkgs.nixlore.dev>
References: <96092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96092#issuecomment-680772871
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> removing the options under `security.rngd` might cause people's config to fail to evaluate

`mkRemovedOptionModule` IIRC
