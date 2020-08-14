From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf-xlib: 2019-10-19-unstable -> 2020-06-11-unstable
Date: Fri, 14 Aug 2020 13:42:41 +0000
Message-ID: <95424.r467584420@nixpkgs.nixlore.dev>
In-Reply-To: <95424@nixpkgs.nixlore.dev>
References: <95424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95424#pullrequestreview-467584420
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is just a bump to the merge commit that merged the commit, forgot to update `version` when I bumped it:

https://github.com/dasj19/nixpkgs/commit/5a416c00498512ce9ddced8f3b43ca165c3e11e4#diff-c8862882d458503a4e22fc78519d1ed4

https://gitlab.gnome.org/Archive/gdk-pixbuf-xlib/-/commits/master

The hash is the same:

```ShellSession
$ nix to-sri --type sha256 15wisf2xld3cr7lprnic8fvwpcmww4rydwc1bn2zilyi52vzl2zd
sha256-7Qv6tyjR0/iFXYHx5jPhvLLLt0Ms2nzpyWw02oXTkZc=
```

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
