From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37Packages.apache-airflow no longer builds on master
Date: Tue, 09 Jun 2020 20:12:23 +0000
Message-ID: <89746.c641543939@nixpkgs.nixlore.dev>
In-Reply-To: <89746@nixpkgs.nixlore.dev>
References: <89746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89746#issuecomment-641543939
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bhipple thanks for taking on this - is there something we can wire up to the regular tests to detect breakage like this automatically in the future?

hydra can be configured to issue emails to maintainers. I don't remember the history as to why it was disabled
