From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnunet-fs-gtk: Segmentation fault (core dumped)
Date: Sat, 01 May 2021 21:03:20 +0000
Message-ID: <121436.c830694114@nixpkgs.nixlore.dev>
In-Reply-To: <121436@nixpkgs.nixlore.dev>
References: <121436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121436#issuecomment-830694114
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[pid 113183] openat(AT_FDCWD, "/nix/store/vy1n86p63cgv9z8djwjiyb9k6sfcs4kf-gnunet-gtk-0.14.0/share/gnunet//GNUnet GTK/locale//en/LC_MESSAGES/gnunet-gtk.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
```

`gnunet-gtk-0.14.0/share/gnunet//GNUnet GTK/locale//en/LC_MESSAGES/gnunet-gtk.mo` is missing.
