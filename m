From: "frigaut" <frigaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlyoffice-bin: Fail to start on Wayland, could not load plugin "wayland-egl"
Date: Thu, 03 Mar 2022 09:21:21 +0000
Message-ID: <128485.c1057840405@nixpkgs.nixlore.dev>
In-Reply-To: <128485@nixpkgs.nixlore.dev>
References: <128485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128485#issuecomment-1057840405
X-GitHub-Login: frigaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it works with 
`QT_QPA_PLATFORM=xcb onlyoffice-desktopeditors`
