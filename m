From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: allow systemd units to access /tmp/paperless
Date: Wed, 20 Sep 2023 17:25:12 +0000
Message-ID: <256323.c1728152137@nixpkgs.nixlore.dev>
In-Reply-To: <256323@nixpkgs.nixlore.dev>
References: <256323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256323#issuecomment-1728152137
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been running paperless-ngx 1.17 without this fix for a few months and it has been successfully ingesting documents for me, both from the `consume` directory and via http uploads.  What do the errors look like?  I'm curious what I may have done differently to avoid the issue.
