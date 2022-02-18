From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimdot not displaying graph on darwin
Date: Fri, 18 Feb 2022 21:00:23 +0000
Message-ID: <158764.c1045182827@nixpkgs.nixlore.dev>
In-Reply-To: <158764@nixpkgs.nixlore.dev>
References: <158764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158764#issuecomment-1045182827
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried some dot invocation and it wasnt really helpful, the best I could think of would be using e.g. using dot to produce jpg and some webserver to see it on the browser which automatically refresh it by using inotify.
