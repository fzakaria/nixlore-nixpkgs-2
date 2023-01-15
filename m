From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6, python3Packages.pyqt6: unbreak on darwin
Date: Sun, 15 Jan 2023 02:14:27 +0000
Message-ID: <204724.c1383026616@nixpkgs.nixlore.dev>
In-Reply-To: <204724@nixpkgs.nixlore.dev>
References: <204724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204724#issuecomment-1383026616
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, there are regressions from #192057 and #208440 that prevent building qtbase on darwin...
