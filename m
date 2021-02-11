From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox hardware video acceleration failes due to missing kcmp() system call
Date: Thu, 11 Feb 2021 22:29:11 +0000
Message-ID: <112082.c777835185@nixpkgs.nixlore.dev>
In-Reply-To: <112082@nixpkgs.nixlore.dev>
References: <112082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112082#issuecomment-777835185
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat What do you think. Should we enable kcmp anyway now that mesa seems to depend on it? It seems like the right thing to do.
