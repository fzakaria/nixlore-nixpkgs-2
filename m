From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: init
Date: Tue, 18 Jul 2023 12:10:42 +0000
Message-ID: <243550.c1640094962@nixpkgs.nixlore.dev>
In-Reply-To: <243550@nixpkgs.nixlore.dev>
References: <243550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243550#issuecomment-1640094962
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works after manually pointing element to the service domain. Not sure what's wrong here, probably something off with my .well-known files.

Works for me™

But jokes aside, your `.well-known` looks good to me and the sliding sync proxy responding properly on the necessary paths as well.
Maybe your client being a bit weird then?
