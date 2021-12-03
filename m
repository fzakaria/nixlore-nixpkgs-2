From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyjwt: 2.1.0 -> 2.3.0
Date: Fri, 03 Dec 2021 14:52:37 +0000
Message-ID: <148435.c985583095@nixpkgs.nixlore.dev>
In-Reply-To: <148435@nixpkgs.nixlore.dev>
References: <148435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148435#issuecomment-985583095
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update to 2.1 required a bunch of fixes as there are modules which are pinning `PyJWT`.

Rebuilds see https://github.com/NixOS/nixpkgs/pull/121891#pullrequestreview-653670737
