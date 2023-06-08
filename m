From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: darwin fixes
Date: Thu, 08 Jun 2023 15:31:59 +0000
Message-ID: <225548.c1582834550@nixpkgs.nixlore.dev>
In-Reply-To: <225548@nixpkgs.nixlore.dev>
References: <225548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225548#issuecomment-1582834550
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… and now `mlterm` with `libssh2` breaks without `openssl` again. I want to readd it and write something about its removal not being a good idea, how to word it? (Or should we just disable libssh2 by default?)
