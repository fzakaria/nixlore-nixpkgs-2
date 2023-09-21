From: "genebean" <genebean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-terminal ignores configuration files, discards gui settings
Date: Thu, 21 Sep 2023 03:20:56 +0000
Message-ID: <256428.c1728707355@nixpkgs.nixlore.dev>
In-Reply-To: <256428@nixpkgs.nixlore.dev>
References: <256428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256428#issuecomment-1728707355
X-GitHub-Login: genebean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also @Artturin, thank you! ~~Do you know if the settings in the gui are written to disk anywhere? I'd like to edit there and then copy to my config.~~
I found that the settings are in `.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-terminal.xml`
