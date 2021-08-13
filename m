From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptpad version 4.7.0 is out, but nixpkgs' is at 3.20.1
Date: Fri, 13 Aug 2021 18:07:29 +0000
Message-ID: <128154.c898633494@nixpkgs.nixlore.dev>
In-Reply-To: <128154@nixpkgs.nixlore.dev>
References: <128154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128154#issuecomment-898633494
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada the webserver configuration for cryptpad is quite more involved than a single proxy forward: https://github.com/xwiki-labs/cryptpad/blob/cb0c4363e0d22265835684ab38ba66f61190be5e/docs/example.nginx.conf .
