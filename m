From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redpanda: 22.3.5 -> 22.3.11
Date: Tue, 31 Jan 2023 17:14:39 +0000
Message-ID: <213674.c1410765866@nixpkgs.nixlore.dev>
In-Reply-To: <213674@nixpkgs.nixlore.dev>
References: <213674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213674#issuecomment-1410765866
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can check here, what is the latest commit on unstable
https://status.nixos.org/
It should take another couple of days I think. (depending on how many packages the build farm has in the queue).

also, I forgot to mention, but this package only includes rpk, and not redpanda unfortunately. I never got to packaging redpanda, which is a more arduous task.
