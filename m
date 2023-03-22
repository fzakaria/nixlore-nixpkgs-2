From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nextcloud26: init at 26.0.0
Date: Wed, 22 Mar 2023 20:27:13 +0000
Message-ID: <222372.c1480217540@nixpkgs.nixlore.dev>
In-Reply-To: <222372@nixpkgs.nixlore.dev>
References: <222372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222372#issuecomment-1480217540
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I got bitten by https://github.com/nextcloud/user_saml/issues/709, but considering that we don't ship SAML by default and the workaround is trivial I don't consider this a blocker.
