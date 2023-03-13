From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.floating-input-nvim: init at 2023-03-09
Date: Mon, 13 Mar 2023 16:04:54 +0000
Message-ID: <221001.c1466435471@nixpkgs.nixlore.dev>
In-Reply-To: <221001@nixpkgs.nixlore.dev>
References: <221001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221001#issuecomment-1466435471
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think CI is the biggest reason pushing directly to master is [not allowed, with some exceptions](https://github.com/NixOS/nixpkgs/issues/118661). I's able to catch some trivial errors that people make, which can happen even if the changes have been tested locally. There are also some related discussions [here](https://discourse.nixos.org/t/16957)
