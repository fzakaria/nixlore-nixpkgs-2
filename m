From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 01 May 2022 16:29:44 +0000
Message-ID: <143134.c1114278938@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-1114278938
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I think you have to login as admin user first. Set an admin password like this: https://kanidm.github.io/kanidm/stable/server_configuration.html#default-admin-account

I definetly want to include that in the test, but retrieving the password from the output might get cumbersome.
