From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run cache requires sudo to remove
Date: Wed, 14 Apr 2021 21:46:06 +0000
Message-ID: <119442.c819869304@nixpkgs.nixlore.dev>
In-Reply-To: <119442@nixpkgs.nixlore.dev>
References: <119442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119442#issuecomment-819869304
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right. It's owned by user it just has no write permissions. That's something I can fix when I create the AppImage.
