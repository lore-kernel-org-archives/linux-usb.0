Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290615;
	b=c9oiZxa1ENPNYzRu4zgdgBRH0C7p8srwWpKciIUtC/2djBCPENh2/PfPAdoLCH01gagQ
	 VKgK93b9dpuirTZAVA8QQRbjpeSc21ItbIkKfoSJ2cj9W3AFG0niRHi+af4PphrrH4W4w
	 8KTvvILpwUWqDwwG9c2gZP/x4mn+ZOcNCqmhqVb/IWPAg40X0m57k2ZbZZDPj4gwVt2RW
	 2Ke3hEnJdoEAh/7JSe4GVQhZHkPBXgas+dntDQ4iinUuC7mODSjTbHonDTBG5VjnBgh5l
	 E++Ecqh2Zq/Ee/c92JrUAG5aHGC3ZJwGQrB+5QY4LISODX+av2W/pFkBwBl//JAQRUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nWp3FLjMda33b2ArMqsxcJHTPKz9AZbNy80C1SkfKMc=;
	b=IfxMLxXVMYri6mzzZZfQZq10kBB/ZLxf725SVead+gF/XSTpbTR1RQE9pqfptvHLmUks
	 phIvk58TkCGgO668mEdGiOE8MWatTvBkn6+eOkYEv57LRDqjzKgP7kUZqVQdr8pJr22c0
	 dmMLGTmr20ayRddOYMRZeNjWD8M7sVaXddiqfA2yBLQB3fdQg5tSxOsxHYIqH4WReQEDM
	 0TcqW8WlnnBHYVRkbrXGm+7JLhgkPy+V7TsmJSeUCU20X9RkhlxFXCOVZ9ecZJ79bCfV6
	 Hm5eHn6ruxI3m/q5NRjW1o3S+83rZX701EZDD56nJCh7lN/kvHFl4nvM0UsEr7Rr23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUT1Sf1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318AF606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 13:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUT1Sf1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFB8A1F000D9;
	Sat, 26 Dec 2026 13:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798290614;
	bh=nWp3FLjMda33b2ArMqsxcJHTPKz9AZbNy80C1SkfKMc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jUT1Sf1hN2ASNIaAjwVUZhykeR0BTp498fZCeCi+MM+b/Wee2hwQ4R4ihJvi7hjPm
	 ZnSiN+fmAVH3RPtlKYeyKw6nMihoOxA/EMnPjMWgTjPd9TgVvfmSGTo3J+Ef4NP0bs
	 8BfLGqs0HNWFmyGh0WL5qNlWpsTIA3HpmT66uz4zSqqcThQKvT1HwRcqG+q9y4qdTA
	 2nvsPX3DAgciG/8+NuL827WWbI1x73nQzWfgAx/CZG0bEoXeKYGZsrXTw98/bOfo5B
	 0I+DRfeP/s4T4lnoMDd8EQeFch2letXVaQRXlUlplzLxqfU0HvzN/xWW0q1gOs79pA
	 lmlGW2LI/qNsA==
Message-ID: <sashiko-outbox-288955@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: cdns2: use 32-bit write to disable ep_ien in
 cdns2_quiesce()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongchao Wu" <yongchao.wu@autochips.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261226130132.1271043-1-yongchao.wu@autochips.com>
References: <20261226130132.1271043-1-yongchao.wu@autochips.com>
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
Date: Sat, 26 Dec 2026 13:10:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: cdns2: missing Signed-off-by trailer in commit message
--

commit 1378cd6a5d272ddad29f1b9ac36bbd4e5d430c44
Author: Yongchao Wu <yongchao.wu@autochips.com>

> usb: cdns2: use 32-bit write to disable ep_ien in cdns2_quiesce()
>
> ep_ien is a 32-bit register where bits 0-15 control OUT endpoints and
> bits 16-31 control IN endpoints. A 16-bit writew() in cdns2_quiesce()
> leaves IN endpoint interrupts enabled on disconnect or UDC stop.
>
> Use writel() to clear the full 32-bit register, matching the rest of
> the driver.
>
> Fixes: 3eb1f1efe204 ("usb: cdns2: Add main part of Cadence USBHS driver")
> Cc: stable@vger.kernel.org

[Severity: High]
The commit message is missing a Signed-off-by trailer, which is required for
Developer Certificate of Origin sign-off before the patch can be applied.
Should this include:

  Signed-off-by: Yongchao Wu <yongchao.wu@autochips.com>

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226130132.1271=
043-1-yongchao.wu@autochips.com?part=3D1
