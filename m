From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary cache opencv + gtk
Date: Mon, 18 Nov 2024 16:27:06 +0000
Message-ID: <165724.c2483528602@nixpkgs.nixlore.dev>
In-Reply-To: <165724@nixpkgs.nixlore.dev>
References: <165724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165724#issuecomment-2483528602
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But `enableUnfree` will prevent binary cache I think?

Yes. So we only disable the unfree part and enable the rest.
