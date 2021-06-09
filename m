From: "tcmal" <tcmal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldb: fix python lldb library
Date: Wed, 09 Jun 2021 15:10:55 +0000
Message-ID: <126091.c857787745@nixpkgs.nixlore.dev>
In-Reply-To: <126091@nixpkgs.nixlore.dev>
References: <126091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126091#issuecomment-857787745
X-GitHub-Login: tcmal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a wrapper and since it was needed anyway, moved the python module to the lib output.

I don't have time to fully build all the versions on my machine but all the patches apply and v11 works fine.
