From: "ryanofsky" <ryanofsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `machinectl pull-tar` doesn't work anymore
Date: Tue, 04 May 2021 03:21:37 +0000
Message-ID: <108158.c831660789@nixpkgs.nixlore.dev>
In-Reply-To: <108158@nixpkgs.nixlore.dev>
References: <108158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108158#issuecomment-831660789
X-GitHub-Login: ryanofsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
wget URL
machinectl import-tar FILENAME
```

does seem to function as workaround for

```
machinectl pull-tar URL
```
