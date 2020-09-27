From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofimoji: init at 4.3.0, wtype: init at 2020-09-14
Date: Sun, 27 Sep 2020 22:41:46 +0000
Message-ID: <98972.c699697529@nixpkgs.nixlore.dev>
In-Reply-To: <98972@nixpkgs.nixlore.dev>
References: <98972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98972#issuecomment-699697529
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, these expressions look all good. The issue now is we need to adhere with the commit policy.
> The headers of the commits are good, it's just they need to be individual like
> 
> ```
> maintainers: add JustinLovinger
> rofimoji: ...
> wtype: ...
> ```
> 
> Could you fix this by doing a `git reset @~1 --soft` and re staging and committing them separate?

@worldofpeace done :)
