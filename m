From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineflash: init at 0.5.4
Date: Sun, 12 Nov 2023 16:16:22 +0000
Message-ID: <243312.c1807172499@nixpkgs.nixlore.dev>
In-Reply-To: <243312@nixpkgs.nixlore.dev>
References: <243312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243312#issuecomment-1807172499
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied your suggested patches and building works fine, but executing `./result/bin/pineflash` results in `A massive error occured, not sure whats goin on here.` and funnily enough exit code 0. Do you have a idea why that happens?
