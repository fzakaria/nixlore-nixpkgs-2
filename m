From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nginx` test failing
Date: Tue, 19 Oct 2021 18:01:07 +0000
Message-ID: <142184.c946968414@nixpkgs.nixlore.dev>
In-Reply-To: <142184@nixpkgs.nixlore.dev>
References: <142184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142184#issuecomment-946968414
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build you link looks like an OpenSSH test failure, quite possibly for harness-related reasons. Where does nginx test fail? (Must-fail test-components do fail as they should)
