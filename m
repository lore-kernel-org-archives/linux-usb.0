Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674433;
	b=vZxbXsObRhfTotMvT2UQR6m776HL0AKmq13lcPZmlKKjbveiOz4MkMCorDOVD2qwLhOU
	 KCCwOvO3u6IaIVJ2Fx4OPunvjpqydpnIpYCXHftW8VIk1d4IeE9v3kVmjzOcweZ16Xnnn
	 DabMtnSjIsxf2kRFnZ9WKwCd3fbKAdFO4noAh0kcIjeF59F6RVbzaFrwPcsdtnzLBpsFF
	 61nP8ZWESgASDhCIEsphRXEkCgATpASQOZ7W/4U5JQTPHTis+IcHeuf6nguHj1tz4RlSM
	 TIFzc7HU02uD92tBKAi19X68UTAY9C0l86GMFvytTS6BaAuSASqp0w/DecXb1At62OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674433;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t8HUExeLTDrIY5hLcSi7OgCTNlgoPvzqVfciL340IsE=;
	b=NxnBSi/u/MgoKa1LB/o3MNHTrUT+ky4o/sUMgxOtCptYP4omsOGhIz+85I6kMp3tfqvb
	 DzTEp7zF4z0Sxsrh3Xm6WB4oFnbuLjA04tfMhQ4s99s/D7pCLF+yMlqErIPVITntyqdtj
	 vH+qZIgWzAU0+udPzEM79uwbWExcYgajzLg54zyTv4jEZyoX7DM91pRJq6T6qnxKnx7uW
	 DhgIIkXPjkZpzSfYlHKjPyxBsw1l3Me/7hu+fBqEJdqAYNfTe6GWvyAKSX2H+XmMD7/VS
	 AUapgNja77Z0McrjkN7H+/PsdWnLJaoBZUHG0YFWFztc8Z/8x1Bkfhpd4kbWmC0ekVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9e7SfoV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA557606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 10:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9e7SfoV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0715F1F000D9;
	Sat, 19 Dec 2026 10:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674433;
	bh=t8HUExeLTDrIY5hLcSi7OgCTNlgoPvzqVfciL340IsE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c9e7SfoVjScqQnO+78Pf/w05WFxcGU7q99n2oLA2FyPUFpPSMU78HNPxNI1u3Hji8
	 ZdqGImrzueURIaxBmAeA9IIq37ZvrkSeVblyauI3Bstsc9oyfcnrCsBqRmvKSJPSsY
	 4XK0NS6IeOUd9REFjFAt63yoazmQCxdKKYLTzHwJKNukEY9PeRzr0+Q28laas8NW6D
	 M/FtMGw3VeENTN1SX9Bo55pOYR3jMzZZSmpRcVqxgFFvwnJIkDo1UTaCnt0JL8b7CH
	 XLptj6lw+IRxuHpw86OVxQqmup2fKKzpCJURqvBa2qFFkSfyg/4FEg8fNqtMcCAZYY
	 LfrQUr070gkdg==
Message-ID: <sashiko-outbox-279313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: dwc3: dwc3-octeon: fix port power GPIO output
 select field
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219095125.10134-1-kaloz@kernel.org>
References: <20261219095125.10134-1-kaloz@kernel.org>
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
Date: Sat, 19 Dec 2026 10:00:32 +0000

> GPIO_BIT_CFG[OUTPUT_SEL] routes the GPIO to the USB port power signal.
> On OCTEON III it is bits 20:16, with bits 15:12 reserved. The
> cvmx_gpio_bit_cfgx union carries the CN6xxx layout (CLK_SEL 13:12,
> CLK_GEN 14, SYNCE_SEL 16:15) with output_sel added above it at 21:17,
> so the driver programs the wrong field. On a CN70xx board VBUS never
> turns on.
>=20
> Program the field through an explicit mask instead.
>=20
> Fixes: 93e502b3c2d4 ("MIPS: OCTEON: Platform support for OCTEON III USB c=
ontroller")
> Cc: stable@vger.kernel.org
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219095125.1013=
4-1-kaloz@kernel.org?part=3D1
