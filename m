From: "onthestairs" <onthestairs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttoolbox: init at 3.7.1
Date: Thu, 07 Dec 2023 13:35:20 +0000
Message-ID: <203480.c1845354823@nixpkgs.nixlore.dev>
In-Reply-To: <203480@nixpkgs.nixlore.dev>
References: <203480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203480#issuecomment-1845354823
X-GitHub-Login: onthestairs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing @pbsds. I've addressed your comments.

After rebasing on master, I had to take a patch from the repo (there is no more recent release with the fix commit), so that the program would compile with the newer version of the c++ compiler. Is that ok?
