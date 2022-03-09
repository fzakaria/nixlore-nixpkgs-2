From: "nbr" <nbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf-bin: init at 0.12.6-1
Date: Wed, 09 Mar 2022 18:00:57 +0000
Message-ID: <144539.c1063205937@nixpkgs.nixlore.dev>
In-Reply-To: <144539@nixpkgs.nixlore.dev>
References: <144539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144539#issuecomment-1063205937
X-GitHub-Login: nbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This works for me, anything else needs to be done before we can merge this ?

@kirillrdy I removed the draft label. We also might want to check this before merging: `For non-Linux: Is sandbox = true set in nix.conf?` (feel free to do that if it's convenient for you).
