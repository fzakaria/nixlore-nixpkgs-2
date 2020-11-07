From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.15.0 -> 5.15.1
Date: Sat, 07 Nov 2020 01:02:21 +0000
Message-ID: <102216.c723364998@nixpkgs.nixlore.dev>
In-Reply-To: <102216@nixpkgs.nixlore.dev>
References: <102216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102216#issuecomment-723364998
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this PR separately and it only fixed `audacious` for me, `vlc` and `psi-plus` were still having light theme. So both #102594 and #102216 to fix Adwaita Dark for Qt applications.
