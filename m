From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: editorconfig enforcement for PR is counterproductive
Date: Wed, 28 Apr 2021 15:58:47 +0000
Message-ID: <121027.c828573221@nixpkgs.nixlore.dev>
In-Reply-To: <121027@nixpkgs.nixlore.dev>
References: <121027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121027#issuecomment-828573221
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the following options to resolve the current situation:

- autocommit the changes (not sure we can do that securely?)
- explain to the user when CI check fails what they should do
- remove the check all together
