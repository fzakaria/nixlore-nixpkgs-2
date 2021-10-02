From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: 1.1.39 -> 1.1.42
Date: Sat, 02 Oct 2021 20:17:58 +0000
Message-ID: <140273.c932815114@nixpkgs.nixlore.dev>
In-Reply-To: <140273@nixpkgs.nixlore.dev>
References: <140273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140273#issuecomment-932815114
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, that was one of my blind attempts. to remove/move the .factorio. It seems i do have a currently-playing-background folder, and if I make a currently-playing folder it gets deleted as you try to start the initial campaign. I thought maybe it has to do with running full-screen/non-fullscreen (the "-background" suffix?), but couldn't figure out if this was related or not.
