From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The sources of `nmigen` packages are a fork of the original nmigen by m-labs
Date: Fri, 01 Oct 2021 10:15:01 +0000
Message-ID: <140015.c932102223@nixpkgs.nixlore.dev>
In-Reply-To: <140015@nixpkgs.nixlore.dev>
References: <140015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140015#issuecomment-932102223
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For practical purposes m-labs/nmigen, supposedly "upstream", is an outdated and unmaintained repo.

Sebastian wrote to me:

```
> [ ... ] we (M-Labs) are developing a private version of nmigen (nmigen2) [ ... ]
```

I don't want to argue here who is right. I only wish to reach an agreement with the maintainers here at nixpkgs, regarding how to name the project. I think we should use a `-fork` suffix to the current `nmigen` packaged, or mention at least in the meta that it's developed by whitequark.
