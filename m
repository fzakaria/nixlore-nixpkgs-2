From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20220726.1515.da8d1da -> 20220825.0828.c10f01f
Date: Sat, 05 Nov 2022 03:07:30 +0000
Message-ID: <198068.c1304387453@nixpkgs.nixlore.dev>
In-Reply-To: <198068@nixpkgs.nixlore.dev>
References: <198068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198068#issuecomment-1304387453
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dev said that the affected functions are not used in jami. https://git.jami.net/savoirfairelinux/jami-daemon/-/issues/784 Anyway, we can simply update pjsip. https://github.com/NixOS/nixpkgs/pull/199630
