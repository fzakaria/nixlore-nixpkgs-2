From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa-demos is packaged "twice"
Date: Wed, 09 Jun 2021 03:42:38 +0000
Message-ID: <89109.c857347984@nixpkgs.nixlore.dev>
In-Reply-To: <89109@nixpkgs.nixlore.dev>
References: <89109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89109#issuecomment-857347984
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it might make sense to have glxinfo as extra package. it has a different use than the demos

but one could also argue that we should package software as upstream intends it. it is actually not packaged this way often. only AUR, MacPorts and us https://repology.org/project/glxinfo/versions
