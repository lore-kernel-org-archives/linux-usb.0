Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798264081;
	b=MqWeRcdShqyEOqbrDIDX82yLS3vZghd535oMsti2Hu79WoZaqsbehDiuJ/maJQMtdDOe
	 Hy0mfsJApujieeyDY8Sebupyf76ZhgjCgSkxNHRL0bWb8ISRf7NP9YbLS4QcZwNRhJsIh
	 hCIVGr7rUM2KCUYqR6MGHTGcKlu8GjdS3L5LMSugerXXdzFfdcOeWIhoSjj0ZxgTe4Y32
	 dZ6q+bw/RRfjZkOGeWdOfE/bUhYRaL3aFAtaCwvSW+tcPQd7HU+DgzkSbbRi9B7ACFG22
	 phmhAqrbnk0zirc86Vil7wDpyaAU6AZJm2qvJAtPqrtSaH1x275tntYwpA1Zym3+Xxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798264081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tukkuPx2JsvOedXsmAQdK7DsKxHl9ihgmZYBPJt/Nc4=;
	b=LaEMdXN1RRYmU35I37/VmJhmBJLLK3qiAkTmH7VCOBksWey7vCu0MOtk7q59gKXzJWMw
	 W5CbyhzKfvgzmGRqg1ngJ2Otux/9s6x2mL/OWlygBkR1xbhDxDQliAd5y8iOxj0GtPfF3
	 HVYn1eAH0wy0vh+32bLNCobEnYCFMjGGKX/8gGtNoI5ov+bqn6yBKKaYnpd2G22EyC2XF
	 FmERXVOY9DAqtn8W2Js3zYM/mDw9D0AGl6cgBdfJat9j0cIku5ccPoHTfI+fyY2mAjJXQ
	 epsFPysUZhkxdARfLOdyU2ySEpR8sYwJiMwNu9RjOySHEnQe9r6eWYvCDJZnjQnmK+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovuB7wgx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37660606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 05:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovuB7wgx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D4D1F000D9;
	Sat, 26 Dec 2026 05:48:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798264080;
	bh=tukkuPx2JsvOedXsmAQdK7DsKxHl9ihgmZYBPJt/Nc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ovuB7wgxV3HS5qLVN1nmYN4GCCeONZG4zrNmab2vGO16R+SNStMpP7eBPN6ahGB3K
	 JHS7EmS53kFFHmUpPlMMqyh4G90Sn093O3+HmwLE318J9Rb0PzVBirXGecKpSD0LLm
	 oVO8NIIZlNv01JfG5n3WOwrEZ1E+mfB8d3IhPNH1dCTFW2/nPld9beV8ow68dyknsj
	 GB7LxeBKZE4EnHQUsdu5xxr/sgk3aLKMdmWGHpGB6/K9Cpn/eHwUPuFkyUKK2DiJEh
	 O0yEWU6ZnpuGQrKMzwOb+BeCZZGagIyUaLbjLqMdWZq0IAI4r4CS816b8zfwHR7Q6/
	 HIKXYZFS3krtw==
Message-ID: <sashiko-outbox-288686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: lpc32xx_udc: free IRQs and flush
 pullup_job on teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261226053705.3919638-1-congnt264@gmail.com>
References: <20261226053705.3919638-1-congnt264@gmail.com>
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
Date: Sat, 26 Dec 2026 05:48:00 +0000

> lpc32xx_udc_probe() registers four IRQs with devm_request_irq() and
> devm_request_threaded_irq(), while lpc32xx_usb_vbus_irq(),
> lpc32xx_usb_lp_irq(), and pullup() schedule udc->pullup_job. Neither
> lpc32xx_udc_remove() nor the probe error paths free these IRQs or drain
> pullup_job before destroying DMA pools, disabling the clock, and
> dropping the ISP1301 I2C client reference.
>=20
> Switch to non-devm request_irq()/request_threaded_irq() so all four IRQs
> are freed before teardown on probe error and remove, and call
> pullup(udc, 0) + flush_work(&udc->pullup_job) after freeing all IRQs.
>=20
> Fixes: 408b56ca5c8e ("usb: gadget: udc: lpc32xx: simplify probe")
> Fixes: 24a28e428351 ("USB: gadget driver for LPC32xx")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226053705.3919=
638-1-congnt264@gmail.com?part=3D1
