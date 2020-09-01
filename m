From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailcatcher Ruby gem with native extension broken on macOS
Date: Tue, 01 Sep 2020 18:37:09 +0000
Message-ID: <96908.c685059197@nixpkgs.nixlore.dev>
In-Reply-To: <96908@nixpkgs.nixlore.dev>
References: <96908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96908#issuecomment-685059197
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream issue that was fixed two years ago: https://github.com/eventmachine/eventmachine/issues/830
Needs to be reported to Mailcatcher upstream for using an updated version: https://github.com/sj26/mailcatcher/blob/94da6e03c114495dc566f61df159ffe425dfd882/lib/mail_catcher.rb#L5
