From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl: 8.4.0 tracking issue (CVE-2023-38545, CVE-2023-38546)
Date: Fri, 06 Oct 2023 14:00:16 +0000
Message-ID: <259385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259385
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/curl/curl/discussions/12026

> ## Severity HIGH security problem to be announced with curl 8.4.0 on Oct 11
> 
> We are cutting the release cycle short and will release curl 8.4.0 on October 11, including fixes for a severity HIGH CVE and one severity LOW. The one rated HIGH is probably the worst curl security flaw in a long time.
> 
> The new version and details about the two CVEs will be published around 06:00 UTC on the release day.
> - CVE-2023-38545: severity HIGH (affects both libcurl and the curl tool)
> - CVE-2023-38546: severity LOW (affects libcurl only, not the tool)
> There is no API nor ABI change in the coming curl release.
> 
> I cannot disclose any information about which version range that is affected, as that would help identify the problem (area) with a very high accuracy so I cannot do that ahead of time. The "last several years" of versions is as specific as I can get.

\- @bagder

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259385
