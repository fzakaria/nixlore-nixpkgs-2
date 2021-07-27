From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Oracle Cloud Image - tracking issue
Date: Tue, 27 Jul 2021 13:22:23 +0000
Message-ID: <129891.c887508232@nixpkgs.nixlore.dev>
In-Reply-To: <129891@nixpkgs.nixlore.dev>
References: <129891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129891#issuecomment-887508232
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A friend and I have had success building an EFI qcow2 image with `make-disk-image.nix` and uploading it. Auto resizing etc works - I might have a go at porting the metadata SSH key grabber from one of the other image templates, and post an MVP.

I also emailed the person who is credited with posting the Kali Linux image, which is the only other free distro I can see in the marketplace, to ask about the transfer fee situation.
