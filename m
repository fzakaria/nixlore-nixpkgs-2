From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Comment.nvim doesn't work when lazyloaded
Date: Fri, 10 Jun 2022 16:17:43 +0000
Message-ID: <177092.c1152527146@nixpkgs.nixlore.dev>
In-Reply-To: <177092@nixpkgs.nixlore.dev>
References: <177092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177092#issuecomment-1152527146
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packer doesn't do anything special, it just sources files in the after directory if there are any.
