From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Tree sitter fetch all grammars
Date: Thu, 24 Dec 2020 16:19:40 +0000
Message-ID: <107514.c750920853@nixpkgs.nixlore.dev>
In-Reply-To: <107514@nixpkgs.nixlore.dev>
References: <107514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107514#issuecomment-750920853
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unsure how the lua grammar was added, since the update script would definitely not keep it.

We are going to have to add a list of extra grammars to the updater.
