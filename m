Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162213;
	b=41uNh8nnFWtEC1bkccSdXXeJUo3la8GsFNLMQKmvUhyHagGzBPDfFcQAlpnaiNdEjgAl
	 UeT4DlvIOA+3s78zItU6cZ8FigPb3LCUe7VSKZuzLOnevRBtKK054By4shgheufg3aadc
	 S3SoCi4WF71vTHzslXV1U5SA8KnM9kXpHJ8yE+m0R/7xFeEivzMmyzBQt3pDuIQpIZHle
	 8JZ++/fNoVKmgT4GkMThm0s4hZlwpvvXg0x7g92UtB25C5epeOXuybgSblTtk8kv/JQZ5
	 YtiokPaUaSpfq4xJruQx2fnzplSFf10al8YyCQ3+jkSUpqiy/cWlK2m32rQJu3nvHXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NquyE41oWW3n1gTT3PaSzCBPFSrIdH1TDNpjx++Vtq8=;
	b=2Ue05JQ/1wO4Hwvoxi8P1nR2mmUL34+DG4z2R13ivM4kOCSezgoLqvVWHKI5+55S+UZY
	 IvSc6uJG9Fz75YYBqVmDBK7NC/IfnCioXUmSejVR2LWesoJYxzdjp1zOPfEbi6KyIGYex
	 Mam4tQXxR7FGDxt8bhC1Hg0jeiR++r4QJlsT6/ambKRVCIlacVQdHhcC7FxbD5PJOjxua
	 6CfYoLIN/kN1M5zcPJDRGOtoiMZONamFijG9KHnVcL+bqx+HikbEgRHqI0qJdVGT8vKeY
	 IOFPb0WgupnYcwPXGODucSpFaJTqCdlIl5VZLaIXQOrBg9o2qKVRWJfOdBLXMPbRicA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll6dCMFf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47312606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll6dCMFf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B995A1F01563;
	Sun, 13 Dec 2026 11:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162212;
	bh=NquyE41oWW3n1gTT3PaSzCBPFSrIdH1TDNpjx++Vtq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ll6dCMFfjbl6DLQdEDiBrECbwzSIZpRxz7ee0SObj+aOj1aGsW25tgdjCBziWKmps
	 9ikpH9zy72ps1RM0rVZCshopclEVkG+Bicdbk5qRDMLWhbwVd3f6U+SGk1k2ZpB2tH
	 j7NmJ4WJDoYmkHoOmO+gHngpudjhbQg3PA0VaBX/6hFQ++6V1ErI1zMdPNsC/Mu9oi
	 nQc8cU53AC2fXOucC2ocSyTVWRRVrFM+wOO3oMZw7YZSNf6fW4BIdEnE3gmx8gvx3c
	 braHvvqhL7GiV7emTFo5IJnJcTwWfe9j4flBpHAaxhq0tZ9Hm+/K5bVIwdqUYm/X4y
	 7DOtcRkPWS0LQ==
Message-ID: <sashiko-outbox-266737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/10] Add USB support for the Amlogic T7
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:43:32 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1, 3, 7, and 8: no issues found.
- Patch 2 ("phy: amlogic: phy-meson-g12a-usb2: add T7 support"): 2
  potential issues (2 Medium)
- Patch 4 ("usb: host: xhci-plat: add Amlogic T7 support"): 2 potential
  issues (2 Medium)
- Patch 5 ("arm64: dts: amlogic: t7: add the USB controllers"): 1
  potential issue (1 Medium)
- Patch 6 ("arm64: dts: amlogic: khadas-vim4: enable the USB ports"): 1
  potential issue (1 Low)
- Patch 9 ("clk: meson: t7: add a rate table to the PCIe PLL"): 1
  potential issue (1 Low)
- Patch 10 ("arm64: dts: amlogic: t7: add the USB3 PHY"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2, 4-6,
9, and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213112510.9611=
41-1-tanure@linux.com
