From: "FabHof" <FabHof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build Jekyll site due to Nokogiri failures
Date: Tue, 20 Sep 2022 17:55:32 +0000
Message-ID: <185841.c1252709647@nixpkgs.nixlore.dev>
In-Reply-To: <185841@nixpkgs.nixlore.dev>
References: <185841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185841#issuecomment-1252709647
X-GitHub-Login: FabHof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have exactly the same error. Specifying `gem "nokogiri", "~> 1.10.10"` results in a conflict with github-pages.
So I have no way to get this to run.

Can anyone help?
