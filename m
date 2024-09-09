From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sasquatch: 4.4 -> 4.5.1-1
Date: Mon, 09 Sep 2024 07:43:43 +0000
Message-ID: <219169.c2337367185@nixpkgs.nixlore.dev>
In-Reply-To: <219169@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169#issuecomment-2337367185
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vlaci there might be a dead link as a source for the current version : ![image](https://private-user-images.githubusercontent.com/14914796/363509699-be4340de-ceed-415a-a740-199e7b27d2fc.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MjU4Njc5NzIsIm5iZiI6MTcyNTg2NzY3MiwicGF0aCI6Ii8xNDkxNDc5Ni8zNjM1MDk2OTktYmU0MzQwZGUtY2VlZC00MTVhLWE3NDAtMTk5ZTdiMjdkMmZjLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA5MDklMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwOTA5VDA3NDExMlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTE2Njc1ZTdkNmJiYTg0NTFiNGVkZTRhOGUyMzdlOWExODZkZDIyMzg0ZjU5ZTRiNDU0OGQ4MzE1MDliZmExMGEmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.MGZsBAnqFjQmmt3cwFcqSMtUt9NsGzX0Aq_D5kR2P7E)
> 
> I cannot find the repo on GitHub, maybe there is new unblob that is being worked on that doesn't depend on `sasquatch` ?
> 
> I only found this repo : https://github.com/onekey-sec/sasquatch
> 
> EDIT :
> 
> * `nixpkgs-review` result :
> 
> ```
> 1 package failed to build:
> sasquatch-v4be
> 
> 14 packages built:
> binwalk binwalk.dist diffoscope diffoscope.dist diffoscope.man python310Packages.binwalk python310Packages.binwalk-full python310Packages.binwalk-full.dist python310Packages.binwalk.dist python311Packages.binwalk python311Packages.binwalk-full python311Packages.binwalk-full.dist python311Packages.binwalk.dist sasquatch
> 
> error: build log of '/nix/store/40nfx0yjl4q7965p05dkqgavd9xjbh7j-sasquatch-v4be-4.5.1-4.drv^*' is not available
> error: build log of '/nix/store/bw99kzndaqc2r8bykzcjc34z91a964j0-sasquatch-v4be-4.5.1-4' is not available
> ```

It must have been a github api error, as the source is there...
