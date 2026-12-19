Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670876;
	b=RNfgMIeGuUyDiOxRoSVY9Fq1BRx1bpvbl2OlhJsWKQmkfudOb8fqtfw5ASpQSZPbUB8E
	 jB0zRua2lCWJYCA/OYE+qBvQaIETnKq087oyhKOz5QEsD9jNql7RRHrUm1AE2wnJGoO2C
	 PBdA8yrXkKc0rTdhoScxDb8+YOjjaPsadJjYqCMklANg9TKnkQnQ29cdu/RQmW2USbAfY
	 6LTddvwrXsztmkKsG1QFjgfFpEzIuOkQvh8lTu2UaCUKCBVNxBehz+HfPKOycgpk1hCSr
	 2cM9XYyxmaOEj7qCj8WhVyVI+FVDhvgov3yIssQeDLBmfGO2gRMKfFUXXEMmfzn46nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670876;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u8K+yuFmWcUAUp5c7ualpQNM3xrqhafKU53c9tvivqk=;
	b=id7/MbrKTZo6ZuT5SZN8kRkGv74padkEOgD71ZybnuTGDMguIJ9nf7022oU+mwbfjMiP
	 wOHAoXX4jTWHhQzYkVvpVQoLWCS1eSHl/JjvRO4skvw/oivA1GJ1rBumTkWrg66cfWpQo
	 RoCCxVEbzinsjw3rmsLE7t59DpcOxD3KBdlNOJcSS4RfYSDFxY+FVPIEo7gNwoEMp6Lvk
	 l91IpQFnzentfBByeN5B4LSO7RK1SK0aLiXT5zGZLfI0gNICtDkjxeNDNcYofxdp3IUJ0
	 V8qgVceP3okSqJbaK2NtrUUoC4sThGcihv8USgNWHFU+8guBdVGWd8gDoUgcUMa2wcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8eBg5um;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872DB606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 09:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8eBg5um
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394211F000D9;
	Sat, 19 Dec 2026 09:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670876;
	bh=u8K+yuFmWcUAUp5c7ualpQNM3xrqhafKU53c9tvivqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P8eBg5um8Jga011v9Lih/1Jwlg4XoZ+Exe1+CYRqyiL8fmZnpGw0/XiMViLw2JBwb
	 7Rp5/4sRKcM63b5Z5v2CJTWoaM6g6R68WDcoVdu0Xgwb49iikQonca18m9W/1AIN2x
	 JDZ4sjFRy1ny5iiA/D8t1E+s+lNLACi78Ug/3YrvmLH0F0kNernkxaWGXN2P59zL27
	 1gNrJTO3MtQ3CquIu3ABK/g1uGhVMA0nhIsgRvFDyrXs1VOfM4yY3QYXabdsPseBpg
	 Oj7sFf1SUTd8AVuFAQ394RGtBdkk43mpzm2pI96+11VPgTSK/ZdsTniuTSH3jiM88P
	 DVB8TPjuD1xcA==
Message-ID: <sashiko-outbox-279249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] usb: dwc3: meson: g12a: disable vbus on removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoran Wang" <wanghr2026@mail.zgclab.edu.cn>
Cc: linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <179767017371.10732.13735176267946686648@mail.zgclab.edu.cn>
References: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
 <179767017371.10732.13735176267946686648@mail.zgclab.edu.cn>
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
Date: Sat, 19 Dec 2026 09:01:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: meson-g12a: inaccurate pm_runtime_disable() claim in
  commit message
--

commit 71c3f7f2b99defd095d87c76a63f21ed4d33631b
Author: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>

usb: dwc3: meson: g12a: disable vbus on removal

This commit restricts enabling the vbus regulator in
dwc3_meson_g12a_probe() to host mode and disables it in the same
condition in dwc3_meson_g12a_remove().

> The vbus regulator enabled by probe() is never disabled on removal, and
> pm_runtime_disable() keeps the suspend callback from doing it, so VBUS
> stays powered after unbind.

[Severity: Low]
Is the explanation about pm_runtime_disable() accurate?

dwc3_meson_g12a_suspend() is a system sleep callback registered via
SET_SYSTEM_SLEEP_PM_OPS(), so removal does not invoke it and
pm_runtime_disable() does not block it.

The runtime PM callback dwc3_meson_g12a_runtime_suspend() only disables
clocks and never disables priv->vbus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179767017329.10732.=
17414628640517495332@mail.zgclab.edu.cn?part=3D2
