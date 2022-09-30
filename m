From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support systemd-portabled
Date: Fri, 30 Sep 2022 12:36:23 +0000
Message-ID: <193502.c1263519100@nixpkgs.nixlore.dev>
In-Reply-To: <193502@nixpkgs.nixlore.dev>
References: <193502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193502#issuecomment-1263519100
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please note that this is a draft, as the test is able to "attach" and run a portable service, but I did not manage to detach it so far.

Should we mark this PR as draft, until this is figured out, or still disable it by default?

I'd like to avoid people getting their hopes high, trying it out, and then not being able to detach stuff.
