From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: use db username in db init scripts
Date: Fri, 09 Apr 2021 17:59:46 +0000
Message-ID: <117072.c816857175@nixpkgs.nixlore.dev>
In-Reply-To: <117072@nixpkgs.nixlore.dev>
References: <117072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117072#issuecomment-816857175
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would be fine to add a note that tells users they have to manually adjust the state to make sure the user has the permissions when changing the value assigned to this option after the first deployment?
