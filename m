From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: Enable pulseaudio by default
Date: Sat, 03 Oct 2020 09:49:16 +0000
Message-ID: <98490.c703077941@nixpkgs.nixlore.dev>
In-Reply-To: <98490@nixpkgs.nixlore.dev>
References: <98490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98490#issuecomment-703077941
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this has also bugged me.  I don't like using these `config.pulseaudio` flags in packages at all, they just cause recompilation.
