From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-luarocks-packages script broken
Date: Fri, 21 Apr 2023 20:17:17 +0000
Message-ID: <227475.c1518293646@nixpkgs.nixlore.dev>
In-Reply-To: <227475@nixpkgs.nixlore.dev>
References: <227475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227475#issuecomment-1518293646
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I fix that error it just gives me a different one:

```bash
$ maintainers/scripts/update-luarocks-packages
the update member function should be overriden in subclasses
```

(Technically it's not an error but it probably should have been.)
