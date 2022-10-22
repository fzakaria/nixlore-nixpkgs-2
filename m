From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove optional adminAddr setting
Date: Sat, 22 Oct 2022 14:10:01 +0000
Message-ID: <197186.c1287804196@nixpkgs.nixlore.dev>
In-Reply-To: <197186@nixpkgs.nixlore.dev>
References: <197186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197186#issuecomment-1287804196
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not forcing the webmaster to include an e-mail address is fine, but I think we should continue to suggest it. Certainly in `httpd` circles it is considered very bad practice to not include one. 🤷‍♂️

Just my opinion, though. Feel free to merge if you really don't think it provides value in the examples.
