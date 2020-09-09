From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After installing gnome3, XDG_CURRENT_DESKTOP is still KDE.
Date: Wed, 09 Sep 2020 15:04:36 +0000
Message-ID: <97523.c689623075@nixpkgs.nixlore.dev>
In-Reply-To: <97523@nixpkgs.nixlore.dev>
References: <97523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97523#issuecomment-689623075
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is incredibly confusing. I've never seen this happen before :thinking: My only thoughts is that something has to be setting `XDG_CURRENT_DESKTOP`, otherwise it wouldn't reach that state.
