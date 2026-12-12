Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067447;
	b=q59BNautmFa9z1rmR8ODRr+1tvezWDFP2ENypVNhv8gsLEEyG11fjO15xNePjSheKzfL
	 jhNeLzGO0UOiu0RPLjCiiX8BXrM1TVF2sQRSwNlKRYv/ZUvFS+GChkwOjSUTTuouF8kad
	 u6ekXunuGS0HzeR5umfcgW4tI6e6A1FhAeGqtu7FnxToSq1eAQJBeVL1hzajvzEHlVfXv
	 +QRRhK11+na0SbOyA4BtZ1tWm4Hv3EzVwSQ1I1JZfU6UIXqsiAkXHl9FctF0nYQc2bsYJ
	 BXxTZ4LQ7aOZoWKQ2eRS7FjadhBxiPjjr6uexCYcqiyuJ69VEQs0O2U5CUR7Qm4592g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bjOPGj0bBOhQTtCdPrJnzmikSM2p+6SupzPM9KLVH0U=;
	b=MEYzsERA5fgOOpDbMiVRVacImxCzGivQwVpkzSCQQ62G7Qj2NN3Tga6hcVDjtpUmreWu
	 dIY9rLpkKopYvPqI9+crOkzFa37dhDqdZdV4CofQzOxgRC4b7R6x7c6tgbUMApFlXpGzw
	 WlbysednytbTbDr9KqMpQZos1tpWaRDfDOHI9aF2PoIUVufvuzW9lIVLB2CGK2EUCvxSC
	 xG6GGBkVLN9hOjryd+jOpNd2PIa72PDP5L//P4eDTn8Vsw7WawrhE1SDmapxnnlIxxdjB
	 80YIJoyz685tf4y69ftwGOJzdmix8eosExLlxNCHOtv2trPMi63lqiPw9pChXiuscVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnrfGpNN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC610606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnrfGpNN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62BCA1F00936;
	Sat, 12 Dec 2026 09:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067447;
	bh=bjOPGj0bBOhQTtCdPrJnzmikSM2p+6SupzPM9KLVH0U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PnrfGpNNaN4MYp/O+x4xgZWiaXgC++nIRfzhWSSXE2i1sA17Zxa+XPRT5podahnb0
	 5FR8Bx2qXJ7rP8PkCSuVrkjD4Lfvkyv/E+coN+4T5EyQ2ajQ4uOzdIGzStj58i5tOe
	 CLWLKqfY/xX5hSzmPEPGO4znmTEAG3P1la5tfe7qrw07ceOzqHgskjCS4VJsL64Ejx
	 cq3DHCcXFfnx9KvD1SEnHkQo554WOkItIzvbEHjoeii7QaJ05X36bxgQ4Ths5UfznM
	 i1/nSFFkLbzt4J0qZzGt4LC4vjFztjARl7CC+No1kk9LNmDSmHllT9rzvZ7KIDsoEq
	 oMHfVUUarUNuw==
Message-ID: <sashiko-outbox-265272@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: mux: ps883x: Clear the connection status
 after power-up
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
References: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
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
Date: Sat, 12 Dec 2026 09:24:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: ps883x: missing reset on clear failure in
  ps883x_configure()
--

commit 1a41a2abac2ae187a0e79cd606a9e39c7b322cb1
Author: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

usb: typec: mux: ps883x: Clear the connection status after power-up

This commit clears the connection status registers and waits 10 ms after
bringing the ps883x retimer out of reset, before writing the new
configuration.

Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42

> diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883=
x.c
> index 66072a08d3bde..088d0b5f371cd 100644
> --- a/drivers/usb/typec/mux/ps883x.c
> +++ b/drivers/usb/typec/mux/ps883x.c

[ ... ]

> @@ -195,6 +196,21 @@ static int ps883x_configure(struct ps883x_retimer *r=
etimer, int cfg0,
>  		msleep(60);
> =20
>  		retimer->in_reset =3D false;
> +
> +		/*
> +		 * Start from a disconnected state. Without it, a USB 3
> +		 * device plugged in with the reversed orientation is not
> +		 * detected.
> +		 */
> +		for (reg =3D REG_USB_PORT_CONN_STATUS_0; reg <=3D REG_USB_PORT_CONN_ST=
ATUS_2; reg++) {
> +			ret =3D regmap_write(retimer->regmap, reg, 0);
> +			if (ret) {
> +				dev_err(dev, "failed to clear conn_status_%u: %d\n", reg, ret);
> +				return ret;
> +			}
> +		}
> +
> +		fsleep(10000);
>  	}

[Severity: Medium]
Should this error path call ps883x_reset() before returning?  Because
retimer->in_reset is already false here, a regmap_write() failure leaves
the regulators enabled and reset_gpio deasserted.

Callers like pmic_glink_altmode_enable_usb() only log the error without
resetting the retimer, so the next non-reset ps883x_configure() skips the
clear loop and 10 ms delay.  Calling ps883x_reset(retimer) on failure
puts the chip back in reset so the next call retries the full sequence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212091405.4182=
165-1-ramonjesusmiranda@gmail.com?part=3D1
