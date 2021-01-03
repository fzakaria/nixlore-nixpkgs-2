From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE will stuck when logging in again after using Firefox
Date: Sun, 03 Jan 2021 05:27:32 +0000
Message-ID: <108234.c753570464@nixpkgs.nixlore.dev>
In-Reply-To: <108234@nixpkgs.nixlore.dev>
References: <108234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108234#issuecomment-753570464
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rm -rf ~/.cache/fontconfig/` may fix this. I don't know why.
