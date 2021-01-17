From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.gvusb2: init at 2020-07-27-unstable
Date: Sun, 17 Jan 2021 18:33:26 +0000
Message-ID: <109560.c761858481@nixpkgs.nixlore.dev>
In-Reply-To: <109560@nixpkgs.nixlore.dev>
References: <109560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109560#issuecomment-761858481
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   trying https://github.com/Isaac-Lozano/gvusb2/archive/811fb0f6ee4ef62e0e346a293bb5e3b61ad10b7d.tar.gz
> 
> % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
> Dload  Upload   Total   Spent    Left  Speed
> 0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404
> error: cannot download source from any mirror
> ```

Sorry, I changed `pname` without rebuilding. I pushed the correct repo name: https://github.com/NixOS/nixpkgs/pull/109560/commits/657b7b899f5bcd8bd5fa3416219826706337cbd4
