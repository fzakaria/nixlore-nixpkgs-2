From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Wed, 08 Feb 2023 20:49:59 +0000
Message-ID: <214063.c1423221791@nixpkgs.nixlore.dev>
In-Reply-To: <214063@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#issuecomment-1423221791
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Janik-Haag , I've added a NixOS module for the Anuko Time Tracker service, a test for the module and release notes. Would you mind having another look at this PR? Many thanks!

As I expected the service took way longer to implement than the package, but I learned a lot from what was already there in `nixos/modules/services/web-apps`. If you can, please check if I haven't followed any known anti-patterns again.
