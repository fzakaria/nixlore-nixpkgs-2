From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-export-templates: strip export template file
Date: Sat, 17 Sep 2022 19:46:27 +0000
Message-ID: <170472.c1250130642@nixpkgs.nixlore.dev>
In-Reply-To: <170472@nixpkgs.nixlore.dev>
References: <170472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170472#issuecomment-1250130642
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Sandro (2022-09-17 21:36:11)
> @SuperSandro2000 commented on this pull request.
> ```suggestion
>   postFixup = oldAttrs.postFixup or "" + ''
> ```

This is gone now that I have applied @winterqt's suggestion.
