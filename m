From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Sat, 11 Sep 2021 10:29:48 +0000
Message-ID: <134282.c917383087@nixpkgs.nixlore.dev>
In-Reply-To: <134282@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#issuecomment-917383087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced by #134282 with tests enabled for everything.

I included everything except openstackclient-full. I think we should revisit that in the future depending on what else gets packaged. Maybe it is easier to just make a fake python package which propagates everything.
