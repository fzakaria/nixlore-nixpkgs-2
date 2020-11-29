From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC fixing build-mix
Date: Sun, 29 Nov 2020 06:42:19 +0000
Message-ID: <105002.c735351854@nixpkgs.nixlore.dev>
In-Reply-To: <105002@nixpkgs.nixlore.dev>
References: <105002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105002#issuecomment-735351854
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazing to see so many people pitching in!

I would suggest the following.
- As a short term effort, integrate nix-elixir into nixpkgs. I am personally interested in fetch-mix and build-mix. I think other things can be integrated too.
- As a longer term effort, like @ankhers is suggesting it would be good to have a more elaborate tool. As the effort with this is a little higher, I feel it's better to do it either in parallel or as a second step.

If nobody is against it, I can start anytime with a PR for fetch-mix. As soon as It is merged, I want to integrate build-mix.
@hauleth since it is your code, you have priority if you want to make a PR. If you would rather wait later to make a PR yourself (if you are time contrained) that works fine for me too.

As a reminder the repo https://github.com/happysalada/nix_demo is there for anybody who wants to test.
