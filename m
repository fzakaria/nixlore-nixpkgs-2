From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamback: init at 0.3.6
Date: Fri, 23 Jun 2023 12:08:43 +0000
Message-ID: <231659.c1604191529@nixpkgs.nixlore.dev>
In-Reply-To: <231659@nixpkgs.nixlore.dev>
References: <231659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231659#issuecomment-1604191529
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So as a workaround for the above-mentioned `tkinter` issue, I explicited that steamback use Python311. Not sure if we should just add the package like that and then revert it when the `tkinter` issue is resolved?
