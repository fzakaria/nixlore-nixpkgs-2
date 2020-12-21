From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: manually activate dlm.service
Date: Mon, 21 Dec 2020 09:27:39 +0000
Message-ID: <107294.c748870857@nixpkgs.nixlore.dev>
In-Reply-To: <107294@nixpkgs.nixlore.dev>
References: <107294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107294#issuecomment-748870857
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So instead of rolling it the Arch way, we just start the dlm.service once a card is inserted?
Seems like we could just grab the one that arch use, and then roll with that. 

I will of course test this soon!
