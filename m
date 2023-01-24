From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend does not work
Date: Tue, 24 Jan 2023 11:44:39 +0000
Message-ID: <212415.c1401804703@nixpkgs.nixlore.dev>
In-Reply-To: <212415@nixpkgs.nixlore.dev>
References: <212415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212415#issuecomment-1401804703
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream kernel bug: https://bugzilla.kernel.org/show_bug.cgi?id=216944. I don't think reverting Pipewire is appropriate given the very limited impact.
