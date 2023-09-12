From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastfetch: (darwin) wrong icon, colors, and macOS version are shown
Date: Tue, 12 Sep 2023 07:58:31 +0000
Message-ID: <253545.c1715199358@nixpkgs.nixlore.dev>
In-Reply-To: <253545@nixpkgs.nixlore.dev>
References: <253545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253545#issuecomment-1715199358
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like it's properly reporting what nix tells it. Your nix-info command returns the details that the fastfetch is reporting, as well..
> https://user-images.githubusercontent.com/1778670/267117109-aaff3b23-2a3e-470b-b2e1-9d420d45856a.png
>
> My nix-info returns correct, so it must be something with your nix config. https://user-images.githubusercontent.com/1778670/267119237-6c6b4ce8-bfe7-43d1-b05c-d54c7abfa2ef.png

Hmm, that's weird. I can't find anything in my config related to macOS version.
Since it appears the issue isn't related to fastfetch itself, I'll close it for now.
