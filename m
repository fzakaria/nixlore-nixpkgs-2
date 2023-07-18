From: "thall" <thall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hypnotix: providers not saved to disk
Date: Tue, 18 Jul 2023 05:04:00 +0000
Message-ID: <244020.c1639479249@nixpkgs.nixlore.dev>
In-Reply-To: <244020@nixpkgs.nixlore.dev>
References: <244020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244020#issuecomment-1639479249
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What desktop do you use? If you are not using GNOME / GNOME-adjacent desktop (e.g. Cinnamon), do you have `programs.dconf.enable = true;` set?

KDE Plasma. I had not, adding that solved the issue, thanks!
