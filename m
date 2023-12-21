From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Thu, 21 Dec 2023 20:50:16 +0000
Message-ID: <251687.c1866912358@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1866912358
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol thanks for your commits and time! I've made some suggestions based on a newer version of my flake. You may want to have a look to see what else you'd like to backport: https://github.com/michaelshmitty/cryptpad-flake/blob/main/module.nix
I've made some extra options for the nginx virtualhost settings for example. And there are some bug fixes in it as well. Take what you want!
