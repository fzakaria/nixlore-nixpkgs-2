From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Subtitles
Date: Sat, 29 May 2021 15:42:09 +0000
Message-ID: <124813.c850853503@nixpkgs.nixlore.dev>
In-Reply-To: <124813@nixpkgs.nixlore.dev>
References: <124813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124813#issuecomment-850853503
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried working on it https://github.com/SCOTT-HAMILTON/nixpkgs/commit/e8d02153da6258c62b3617f1d8ab195ee97ea240.
But it doesn't work, I get this error `GnomeSubtitles.Ui.VideoPreview.Exceptions.PlayerCouldNotInitiateEngineException` when trying to run it. 

cf : https://gitlab.gnome.org/GNOME/gnome-subtitles/-/blob/ed48df808aac8f1a20532641b332ba39278272d4/src/GnomeSubtitles/Ui/VideoPreview/Player.cs#L208
