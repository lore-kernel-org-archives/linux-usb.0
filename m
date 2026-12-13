Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154188;
	b=3yBhr3xpX5kLp3G/pXOk/Bm1ZeBaTOX3Q5rBZOVDYtXn8fZIjbzztzT6swjtcUdSOKdZ
	 xgLLxz3GZ0GNWfGTusu5bhKpnXHfHPmgNBoFk4MBARUqkW0dhDq9YomHWYDop6iUDw+tL
	 zpFeBCHaCMcFLSdIvI0Y5LyUFDsYHUwEJaFqRZGqQcWpddXH8IlOYRd+LgDmptkC2oyE9
	 Fi/XugXR8AsIxacaA2AbHW5uWAyGnRu588YRnFnNPcT5DV5x7pMafbUyLcNpcorXn8OdB
	 nmZozl2Rz04q0/O+EB7DsZyERQlj+xAYq5m7ug5DQMoYTYgFDrs5DnfhlJA8Hb6RJfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154188;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IrP4k00yUWsbKu08/dO4KXjt84291jqRoqSCHMHWLvA=;
	b=Yb4/IkfA/oHO6/ko7gluU1Ed3nNQ0CMHFyJ1IZPv2TvN9bFtqPn1tDGcBORMuTN9yqS1
	 2riCu6qGBQ2OD1RPpPTQUDd2O92r5qGrqnn8CWwxSlJ3lby2mcuRHnzTX/BVoMIGWHY3W
	 nfsL8HeZ7tYQlXT2gT+PmdzFlllTZETt2zk9m3Pr5Mxv1KTVzjTQsi4Yhctvftr4Fw6qK
	 C+0te1fCufoUFeVqnBARP2UPCPQ1KMgztqCPbHLGy0fU2Zc7h4C9PrO6YFM8dcbBrzLgE
	 ivwjJz5JruRAw9H2Ez9e/RKcchzfI9AFSiLuHhbcZLYk4XWmizawm2xdHBgWqyhgQmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XEtd/SvY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A39606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 09:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEtd/SvY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50C941F00936;
	Sun, 13 Dec 2026 09:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154187;
	bh=IrP4k00yUWsbKu08/dO4KXjt84291jqRoqSCHMHWLvA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XEtd/SvY3XiR98H0lDxSN0QuQ4Vd8miIjBDrhNotdNRUOR8wJ3gUgVnRoDhra4/N4
	 GJc0QUj544LV6w1275KSZB7utyestVz3kY+Jsra3meJA1VUTG0ZjzZDNbnzV1tVep5
	 QpPlD9KqSSA4LfZyeD76sfDzVd0BmoeSjVvSZnOcvZc8rWTOkiJZaANFMdfIzVOzDA
	 05YGPyRSLfBZ9LkMSRcielSkKoWw3Ck+s0WY+47/0B8t6l1V4DNueD+lOEKtmbRRuA
	 IHc1rBVPpFAXFBSD8k6D/Bzyw7vceZDl9VNT86VLd7CS/5CktMtUxKq45zO2TbiiJS
	 yB4uDWnRVGOPQ==
Message-ID: <sashiko-outbox-266561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] usb: mtu3, phy: xsphy: Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:29:45 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("phy: mediatek: xsphy: Add a BC1.2 detection submode"): 1
  potential issue (1 Medium)
- Patch 5 ("usb: gadget: udc: Add usb_udc_vbus_handler_sync()"): 2
  potential issues (2 Low)
- Patch 6 ("usb: mtu3: Support VBUS sensed outside the controller"): 8
  potential issues (3 High, 3 Medium, 2 Low)
- Patch 7 ("usb: mtu3: Set the USB2 PHY mode on role switches on..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 4-7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-usb-=
v1-0-6760cea7bdb0@yahoo.com
