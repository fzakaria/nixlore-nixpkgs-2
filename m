From: "tshakah" <tshakah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package docker-compose not working anymore under Linux
Date: Mon, 06 Dec 2021 10:29:24 +0000
Message-ID: <147450.c986643670@nixpkgs.nixlore.dev>
In-Reply-To: <147450@nixpkgs.nixlore.dev>
References: <147450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147450#issuecomment-986643670
X-GitHub-Login: tshakah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since docker-compose v2 came out, it is now a docker plugin instead of a separate command. What happens if you run `docker compose`?
