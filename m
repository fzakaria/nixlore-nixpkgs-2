From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: unlink withNuma from withEmbedded
Date: Wed, 08 Feb 2023 16:26:23 +0000
Message-ID: <215334.c1422895196@nixpkgs.nixlore.dev>
In-Reply-To: <215334@nixpkgs.nixlore.dev>
References: <215334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215334#issuecomment-1422895196
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is used in nixpkgs by `amarok` since #195644, so we can't easily get rid of this
