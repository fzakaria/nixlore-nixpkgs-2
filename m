From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teams-for-linux using EOL version of electron (v21)
Date: Sun, 23 Apr 2023 18:38:34 +0000
Message-ID: <226562.c1519128960@nixpkgs.nixlore.dev>
In-Reply-To: <226562@nixpkgs.nixlore.dev>
References: <226562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226562#issuecomment-1519128960
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only just noticed this issue. It was fixed by #226543, which also provided a patch to make screensharing "work" with electron 24 and wayland (which was why it was held back on 21 in the first place)

If you're still having issues, feel free to reopen!
