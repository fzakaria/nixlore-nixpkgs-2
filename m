From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Fri, 05 May 2023 20:40:44 +0000
Message-ID: <215001.c1536757968@nixpkgs.nixlore.dev>
In-Reply-To: <215001@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#issuecomment-1536757968
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out gcc isnt needed, and that the edalize update in between rebases broke the old version, so I updated fusesoc
