From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox (and maybe other GTK applications) file dialog does not correctly conform to DPI scaling
Date: Sun, 28 Mar 2021 08:35:09 +0000
Message-ID: <115144.c808865845@nixpkgs.nixlore.dev>
In-Reply-To: <115144@nixpkgs.nixlore.dev>
References: <115144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115144#issuecomment-808865845
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This is the default dark theme as far as I know, yes. I enabled it by setting `gtk-application-prefer-dark-theme` to `true` in my GTK `settings.ini`.

And does the effect persist with the true default theme (the light one)? I have no clue, but that feels like a thing to triage.
