From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 logout button doesn't show
Date: Wed, 14 Oct 2020 22:09:48 +0000
Message-ID: <100108.c708686967@nixpkgs.nixlore.dev>
In-Reply-To: <100108@nixpkgs.nixlore.dev>
References: <100108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100108#issuecomment-708686967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted the commit on 20.03, seems to fix the issue. 20.09 and master do not seem to be affected so I did not analyse the issue, especially since this 20.03 is so close to EOL.
