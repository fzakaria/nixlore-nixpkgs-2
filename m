From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas: fix darwin build
Date: Mon, 16 May 2022 01:37:35 +0000
Message-ID: <173177.c1127126643@nixpkgs.nixlore.dev>
In-Reply-To: <173177@nixpkgs.nixlore.dev>
References: <173177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173177#issuecomment-1127126643
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, I missed this and went with https://github.com/NixOS/nixpkgs/pull/173215
I'm going to close mine for now.
Just for reference, the substitute thing for darwin is useless (the logs even say that there is no match).
