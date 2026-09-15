From: "Inqurity" <Inqurity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdemu: missing Dbus service (regression)
Date: Tue, 15 Sep 2026 15:06:00 +0000
Message-ID: <154613.c5682640600@nixpkgs.nixlore.dev>
In-Reply-To: <154613@nixpkgs.nixlore.dev>
References: <154613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154613#issuecomment-5682640600
X-GitHub-Login: Inqurity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also still having this three years later
> 
> [@Inqurity](https://github.com/Inqurity)
> 
> * are you sure you're seeing the same error message?
> * do you see the same issue when running `cdemu-daemon` yourself, in a separate terminal?

It was not, in fact, the same error, and was caused by me not rebooting after adding my user to the "cdrom" group. Sorry for wasting time.
