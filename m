From: "tiagolobocastro" <tiagolobocastro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p3x-onenote: 2024.10.110 -> 2024.10.117
Date: Thu, 14 Mar 2024 22:21:17 +0000
Message-ID: <255942.c1998577574@nixpkgs.nixlore.dev>
In-Reply-To: <255942@nixpkgs.nixlore.dev>
References: <255942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255942#issuecomment-1998577574
X-GitHub-Login: tiagolobocastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tiagolobocastro sorry this keeps pinging you. 

Hey, that's fine, though didn't understand why it wasn't able to go ahead with the merge.

> Should we just disable r-ryantm on this package? It seems like it isn't smart enough to update all the different system hashes and it would be bad to just change the x86_64-linux one.

Ah so that's why! How is this done for other packages? Can anything be done to improve this before we disable it?
