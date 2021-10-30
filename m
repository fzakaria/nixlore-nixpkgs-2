From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.nautilus-python: no module named gi
Date: Sat, 30 Oct 2021 07:35:19 +0000
Message-ID: <121077.c955166524@nixpkgs.nixlore.dev>
In-Reply-To: <121077@nixpkgs.nixlore.dev>
References: <121077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121077#issuecomment-955166524
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmm I just tried with the new nautilus-python, but the nautilus python extensions still fail due to missing gi. Is there a reason that you tried to load gi in nautilus-python and not add the prefix arg as in your comment?
