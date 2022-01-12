From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting p10k theme for zsh not works
Date: Wed, 12 Jan 2022 12:50:19 +0000
Message-ID: <154696.c1011012769@nixpkgs.nixlore.dev>
In-Reply-To: <154696@nixpkgs.nixlore.dev>
References: <154696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154696#issuecomment-1011012769
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps you should make the customization in your `p10k` configuration file (`p10k.zsh` in your above example), as the variables are getting overridden in the p10k configuration.
