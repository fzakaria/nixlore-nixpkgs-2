From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imlib2: 1.7.5 -> 1.8.1
Date: Mon, 04 Apr 2022 18:52:07 +0000
Message-ID: <166452.c1087898792@nixpkgs.nixlore.dev>
In-Reply-To: <166452@nixpkgs.nixlore.dev>
References: <166452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1087898792
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LZMA Loader is already active

Build Output
<pre>
------------------------------------------------------------------------
imlib2 1.8.1
------------------------------------------------------------------------

Configuration Options Summary:

Image loaders:
 Regular image loaders
  GIF.....................: yes
  HEIF....................: yes
  JPEG....................: yes
  PNG.....................: yes
  SVG.....................: yes
  TIFF....................: yes
  WEBP....................: yes
 Decompressors
  BZIP2...................: yes
  LZMA(XZ)................: yes
  ZLIB....................: yes
 Containers
  ID3.....................: yes

Build for X11.............: yes
Use X MIT-SHM FD-passing..: yes

Use X86 MMX for speed.....: no
Use AMD64 for speed.......: yes

Use visibility hiding.....: yes

Installation path.........: /nix/store/by1584shbcr2vwmlz17mj0lraaapb8af-imlib2-1.8.1

</pre>
