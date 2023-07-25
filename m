From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locale problems after recent update
Date: Tue, 25 Jul 2023 20:06:24 +0000
Message-ID: <245393.c1650478169@nixpkgs.nixlore.dev>
In-Reply-To: <245393@nixpkgs.nixlore.dev>
References: <245393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245393#issuecomment-1650478169
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like something is wrong with locale generation:
```
locale: Cannot set LC_MESSAGES to default locale: No such file or directory
locale: Cannot set LC_ALL to default locale: No such file or directory
```
