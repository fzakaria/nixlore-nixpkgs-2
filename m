From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 4.6.5 -> 4.7.1
Date: Mon, 20 Mar 2023 09:34:42 +0000
Message-ID: <222129.c1475897636@nixpkgs.nixlore.dev>
In-Reply-To: <222129@nixpkgs.nixlore.dev>
References: <222129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222129#issuecomment-1475897636
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we can override glibmm only for tdesktop. But as this change causes little rebuild, I see no point in doing so.
