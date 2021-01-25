From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue for zoom-us
Date: Mon, 25 Jan 2021 13:03:22 +0000
Message-ID: <107495.c766800762@nixpkgs.nixlore.dev>
In-Reply-To: <107495@nixpkgs.nixlore.dev>
References: <107495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107495#issuecomment-766800762
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a `--pure` `nix-shell` [and unsetting `SSL_CERT_FILE` and `NIX_SSL_CERT_FILE` before running `zoom-us`] did indeed make it show correctly
