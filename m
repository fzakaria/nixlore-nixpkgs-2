From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman run doesn't work under user account
Date: Fri, 17 Sep 2021 12:59:08 +0000
Message-ID: <138266.c921776569@nixpkgs.nixlore.dev>
In-Reply-To: <138266@nixpkgs.nixlore.dev>
References: <138266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138266#issuecomment-921776569
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, after migrating to declarative user creation (and reboot/relogin) it started to work!
