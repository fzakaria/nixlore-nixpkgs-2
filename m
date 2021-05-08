From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Sat, 08 May 2021 13:41:46 +0000
Message-ID: <106696.c835369151@nixpkgs.nixlore.dev>
In-Reply-To: <106696@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#issuecomment-835369151
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am around too in case there is a need to test. Or to help with the
rebasing too.

On Sat, 8 May 2021 at 8:18 AM Benjamin Hipple ***@***.***>
wrote:

> Taking another look at this for #122042
> <https://github.com/NixOS/nixpkgs/issues/122042>, @drewrisinger
> <https://github.com/drewrisinger> are you still available to rebase? It
> looks like the only outstanding merge concern a few months ago was missing
> maintainers on a few python dependencies. You can add me to those.
>
> In the meantime there's been an Airflow 2.0.X release, which seems to
> change around some dependencies:
> http://airflow.apache.org/docs/apache-airflow/stable/changelog.html
>
> I'd be fine with rebasing/polishing this PR as-is and merging, since it
> seems strictly better than what we have currently; but going to 2.X would
> be nice at some point too. It's a shame the dependency closure of Airflow
> is such a mess.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/106696#issuecomment-835360491>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAANNV54ZK222VKYZIVN6F3TMU23DANCNFSM4UXON7IQ>
> .
>
