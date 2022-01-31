From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nextcloud.nix to change log type
Date: Mon, 31 Jan 2022 11:44:41 +0000
Message-ID: <141018.c1025653620@nixpkgs.nixlore.dev>
In-Reply-To: <141018@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018#issuecomment-1025653620
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Is there anything I can do at the moment? It seems this PR is stuck a little bit. As far as I can see, the only thing left is to set the log file to `null` by default. This change involves some other small fixes, but I think all of them are covered in the reviews. What do you think @nivadis? Would you rather not set log file to `null`?
