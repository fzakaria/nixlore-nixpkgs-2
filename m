From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpnc: don't produce non-free binaries by default
Date: Wed, 10 Nov 2021 12:52:45 +0000
Message-ID: <145072.c965103318@nixpkgs.nixlore.dev>
In-Reply-To: <145072@nixpkgs.nixlore.dev>
References: <145072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145072#issuecomment-965103318
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, thanks.  In that case I'm not sure anybody's using this package — it hasn't really been touched except for treewides for years.  So I think we should just go ahead with this, and if somebody _is_ using it and this breaks their use case, and we could fix it with some other approach, they can let us know (or just build the non-redistributable version themselves).
