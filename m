From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: enable tests; lift to top level
Date: Wed, 02 Dec 2020 14:12:16 +0000
Message-ID: <104401.c737254248@nixpkgs.nixlore.dev>
In-Reply-To: <104401@nixpkgs.nixlore.dev>
References: <104401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104401#issuecomment-737254248
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By just using the command line tool (staticjinja build), like in most site generators. This might as well be in a larger python project, but in this case staticjinja is treated only as an executable, not as a library. (this is the only way I personally used this project)

I understand, but would you argue that one typically does so without any additional Python libraries being used aside from those required by staticjinja?
