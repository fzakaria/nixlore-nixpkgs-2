From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qdrant client update
Date: Sat, 09 Sep 2023 12:07:46 +0000
Message-ID: <254014.c1712496226@nixpkgs.nixlore.dev>
In-Reply-To: <254014@nixpkgs.nixlore.dev>
References: <254014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254014#issuecomment-1712496226
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be transparent about the latest force push.
I tested on a darwin x86_64 machine but then noticed that for fastembed, ofborg is failing with a network error, so I disabled the tests for fastembed.
