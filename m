From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Fri, 23 Jul 2021 10:54:30 +0000
Message-ID: <119638.r713603166@nixpkgs.nixlore.dev>
In-Reply-To: <119638@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#pullrequestreview-713603166
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Tested it in a VM with `maps-0.1.9` which works perfectly fine :+1: 
* It would be nice if you could document this in `nixos/modules/services/web-apps/nextcloud.xml`. It may be especially confusing that you have to enable these declarative modules manually in the admin-interface.
