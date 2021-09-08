From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud Theming Favicon Resets when nextcloud-update-plugins
Date: Wed, 08 Sep 2021 14:48:20 +0000
Message-ID: <135899.c915305968@nixpkgs.nixlore.dev>
In-Reply-To: <135899@nixpkgs.nixlore.dev>
References: <135899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135899#issuecomment-915305968
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce, at least it doesn't reset when running `nextcloud-update-plugins.service`. Also, "Wait until X" isn't really helpful when having to reproduce something :) 

It would be helpful to know which version of Nextcloud and which apps you're using. Also, are there any helpful logs? And would you mind sharing your config?

I'm also not really sure if that's an actual distro bug. Have you checked if there are similar issues reported in the upstream issue-tracker?
