From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Fri, 13 May 2022 13:29:10 +0000
Message-ID: <172820.c1126058569@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1126058569
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dictionary size shouldn't affect decompression speed I think, just RAM usage? It should speed up _compression_ a bit though.
