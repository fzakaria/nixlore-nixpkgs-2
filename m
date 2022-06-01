From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: fix permissions on state directory
Date: Wed, 01 Jun 2022 14:05:59 +0000
Message-ID: <175729.r992036030@nixpkgs.nixlore.dev>
In-Reply-To: <175729@nixpkgs.nixlore.dev>
References: <175729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175729#pullrequestreview-992036030
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the PR!

Tests pass, and the change seems reasonable. I cannot find the CVE anywhere online, do you have a link to a description?

Do you think it would be possible to upstream these changes here?: https://github.com/jellyfin/jellyfin/blob/master/debian/jellyfin.service

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
