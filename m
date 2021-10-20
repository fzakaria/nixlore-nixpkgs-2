From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Wed, 20 Oct 2021 07:19:00 +0000
Message-ID: <141866.c947395812@nixpkgs.nixlore.dev>
In-Reply-To: <141866@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#issuecomment-947395812
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! I also had this packaged, but didn't submit the pr yet. Would it maybe be a good idea to make these dependencies optional using ```lib.optional``` (and set to True by default)?
