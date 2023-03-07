From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 07 Mar 2023 01:41:48 +0000
Message-ID: <216245.c1457357548@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1457357548
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at this point it probably makes sense to restore explicit default setting to the module, as it was just prior to it being removed, and removing it again once upstream catches up. the module seems fine, blocking it on an aesthetic issue like this one shouldn't be necessary :)
