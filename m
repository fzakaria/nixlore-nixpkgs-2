From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop menu entries are missing from many desktop applications
Date: Tue, 02 Feb 2021 20:32:31 +0000
Message-ID: <111467.c771962187@nixpkgs.nixlore.dev>
In-Reply-To: <111467@nixpkgs.nixlore.dev>
References: <111467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111467#issuecomment-771962187
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, then it should be reasonably easy to fix this by yourself.
Here is an example where the desktop file is provided by upstream but not installed: https://github.com/NixOS/nixpkgs/pull/100294
Here is an example where the desktop file is created from scratch: https://github.com/NixOS/nixpkgs/pull/86913
