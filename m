From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: correct license
Date: Mon, 14 Mar 2022 01:27:52 +0000
Message-ID: <163999.c1066245684@nixpkgs.nixlore.dev>
In-Reply-To: <163999@nixpkgs.nixlore.dev>
References: <163999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163999#issuecomment-1066245684
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


From the link:

> Accordingly, this means that any code under this license can not be shipped as part of Fedora in source or binary form.

If you amend the source to fetch from here, it should be safe as I strip the Unrar sources:

https://gitlab.com/peterhoeg/7z-free
