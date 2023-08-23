From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflict between twingate service module and services.resolved.enable settings
Date: Wed, 23 Aug 2023 19:49:10 +0000
Message-ID: <251023.c1690545066@nixpkgs.nixlore.dev>
In-Reply-To: <251023@nixpkgs.nixlore.dev>
References: <251023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251023#issuecomment-1690545066
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me fix this up, for now use lib.mkForce.
