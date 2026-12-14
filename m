Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248873;
	b=tfZl1miEIflFnClbf6Y233Z9cIhoE8zVzihf5M6Ju9CSvNSsH1982Il/7/X5s43vw5p+
	 WbjR1OezxDCFEv2WvNu8mnqv/sLsZbM1bE2KGzpiRgiuS0OrGLOqEdM+Cb5UacBSyPI28
	 td1hRucX33eAA07INknZMSiJ0KrfB0t/p5T6Cg1IFlQYCF1JFmh0+mijhxLVdZzyO6NOT
	 jrXQ5Ku0nYjUWGU9aDEcXaWiYMH+oU3biT5yVYTwFPQ0TzGJRGET4F+HVTHEatxqauh2n
	 WmyMe7DkV/lUyPd7wzalhwnj15MAiHlJcWvANYjAKTECeT8UJJFTSEyokmUb263Z77w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248873;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SdL01rOy+QG6Kt3YsPtxdgPSAL0ZCHx6C8VoZCRz5Bk=;
	b=oHLLClysq/K8m04ZkJMSRPldYj/HS/9ViwZgDTHiw/hpDhVq/AtIFJc2brizN/jm5AQX
	 V0yBZ8Ottjcs9SsvqHwd+WiRcH6KwjBr5oxvuLHxV4rGHYy83Otansr3QJsCctzvWSVMM
	 B3qQzaC+79wsyfmzxTomCredt2USxEM1VTbvvjf7IrPJVj89/vuXtruiBrjZBZcJxm8UH
	 LDoo+FOSdN1qh4veb+YRwOUJ4CI1JU+FDlt7Ope792n4ZGGSGez8Dxx/nNDCTSrFQhPao
	 gb2SX+uO4lIZXkFx/VRav0iaMMKiFaOw7g4vps6NRYPt7oXz+E+s9Lhu8Q1s13WQbzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSzbPO+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F99606A329
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSzbPO+0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D60B1F01567;
	Mon, 14 Dec 2026 11:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248873;
	bh=SdL01rOy+QG6Kt3YsPtxdgPSAL0ZCHx6C8VoZCRz5Bk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lSzbPO+0HniyWGRECyqdGsTFIIPjF1kmfYlHO7LC5SlZQnrVMKiRC7k6+bbCXYpbU
	 Y4sBMumRfuyx/5xZBgK1pYy+/kPxj7XPNTJEgtqi1JnISAZOfGrzEpvIxrRYZDS84k
	 5DhXqyUI9ofvq7b4BOcvsJdmtLNsxvAxLKnrXPDa99cEXO0Qr4uw5+peBfyEWrHe8g
	 quodXQkbRF6DjaDaY1ppfH59y0H8CHVco8QYoyfD6v4ZhJKoJuanjNGklA0PbHdAdW
	 FGQCIXTZks39RlAcfPKiehZkCHMrISDjG1xHi3viIw4Cy/JvuLkPJS9HQOQxL/qYmZ
	 nR/WihYWDhleg==
Message-ID: <sashiko-outbox-268476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: dwc3-octeon: fix port power GPIO output
 select field
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214113611.15066-1-kaloz@kernel.org>
References: <20261214113611.15066-1-kaloz@kernel.org>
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
Date: Mon, 14 Dec 2026 11:47:53 +0000

> The port power GPIO is routed to the USB port power signal by
> GPIO_BIT_CFG[OUTPUT_SEL], bits 20:16. The cvmx_gpio_bit_cfgx union
> places output_sel at bits 21:17, so the driver programs the wrong
> field. On a CN70xx board the GPIO stays low, VBUS never turns on and
> no device is ever detected on the port.
>=20
> Program the field through an explicit mask instead.
>=20
> Fixes: 93e502b3c2d4 ("MIPS: OCTEON: Platform support for OCTEON III USB c=
ontroller")
> Cc: stable@vger.kernel.org
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214113611.1506=
6-1-kaloz@kernel.org?part=3D1
