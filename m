Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764019;
	b=gCFRxtAkB/egMsqzrvwLDzRv6Hi3SAyNyWYEPm/lyweKoGvfAj4d2a2bBO4JnVNPKKPW
	 bSkRghpA/qq6lDpmC2SupniMKejBj+oVRtCDd7o37qQxtY6z+vLaJDlWXAQ1H6BjaaVpO
	 icM6VjZHGCI6MGS96SjQPKSG1AtH1tDd1dMLoydbtItT/MokCuXVz9dc5HyrGI6OJ3TKE
	 /fI2JYu/F1bQ7ckh0Hkgw1qHDWaHb6s0Uau9a0JAtzj5TqlC/54lDEFNjIDYptZdspObp
	 1/9dcbESoZz9NYFmFJ/gHLKhNRbpJ7GnagA718bb6Sq2wOCTVZJLWIxdP/iw6U0WkYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764019;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=59ryjy5G8EA7xDfQ/AcVfH2idr7a9S0ixGdiqAXL8+I=;
	b=up//Lb5aGNbQ4EE03mZCaR6QtNWvTOSetcWJyo/Z2cl/GDI/1ZhSrxu7EXafMK9TXBu6
	 +WajywHrzxXvF19v/OpBkYObT4HD4XuW5vuEdaWn4/cZXamG4n3BbCsoTpQR9/GqK2bin
	 sbTWp80TLr9IzcxW2ygTwXXwyoCx+e/fqow4JVpSr/NQnzHtTs36FHHR+1y1+wdDp2qbq
	 VhniBU3JabPesX2pyrKoD5NBJvXczNuZiXD5rUzYahdDMaAD+dXEmR228t7xK8y/2e9us
	 KY+gDe4ommuYarbMstGgYuC10sc0/v6a/jhop1e9n7b5Rz7uVRfYyHOmfwBQXG1NgIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0sZtv3d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F3D606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 00:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0sZtv3d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 641D91F000C4;
	Fri,  1 Jan 2027 00:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764018;
	bh=59ryjy5G8EA7xDfQ/AcVfH2idr7a9S0ixGdiqAXL8+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d0sZtv3dtZUIpuk+L5Q00iHG+++WEM4lEebnVwWXKqXqnhYDqMoFUAImClSj5MSQf
	 7ybTpNa6Rn/7gyOPno+cRyEF/to9e71tgNxf/ytHj0WsQnv8+f68aoNGzMuJOxfFPJ
	 5oVUlMpRsN7XFARVoIdDiwLPf2SQTC8MUV2d7sy0c9jAfWhzBtRP0pIBUWXPHiRpiH
	 t62ES547GVL8EspbyXIoymSaCLwImnfQ3A4Yy65AibGy7cI9hVie0XwyPuB7IycaRF
	 ce0JXP6+cMpiNlAxOxXz6h5+IINET9yJnOU+0Zv+cPXlVv/5mPcm1FpLgRqy3GeOjY
	 90N6foN4df2Rw==
Message-ID: <sashiko-outbox-294397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: renesas_usbhs: check the endpoint number from
 wIndex
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: linux-usb@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20270101-usbhs-recip-windex-v1-1-e217977a1fbe@gmail.com>
References: <20270101-usbhs-recip-windex-v1-1-e217977a1fbe@gmail.com>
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
Date: Fri, 01 Jan 2027 00:40:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: renesas_usbhs: unratelimited hard-IRQ dev_err() on host
  wIndex
--

commit a20b52b518336fb722909141aea31e3a8eae2cfd
Author: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

usb: renesas_usbhs: check the endpoint number from wIndex

This commit adds a bounds check on the endpoint number extracted from wIndex
in usbhsg_recip_run_handle() before indexing gpriv->uep[], returning -EINVAL
when the index is out of range.

> diff --git a/drivers/usb/renesas_usbhs/mod_gadget.c b/drivers/usb/renesas=
_usbhs/mod_gadget.c
> index 92f4f35f8bb1e..efea0d1389277 100644
> --- a/drivers/usb/renesas_usbhs/mod_gadget.c
> +++ b/drivers/usb/renesas_usbhs/mod_gadget.c
> @@ -413,6 +413,11 @@ static int usbhsg_recip_run_handle(struct usbhs_priv=
 *priv,
>  		    struct usb_ctrlrequest *ctrl);
>  	char *msg;
> =20
> +	if (nth >=3D gpriv->uep_size) {
> +		dev_err(dev, "wrong recip request\n");
> +		return -EINVAL;
> +	}

[Severity: Low]
Can this unratelimited dev_err() let a USB host flood the kernel log from
hardirq context?

usbhsg_recip_run_handle() is invoked from the hardirq handler via
usbhs_interrupt() -> usbhsg_irq_ctrl_stage().  A buggy or hostile USB host
can repeatedly send standard control requests with an out-of-range endpoint
number in wIndex, triggering printk on every interrupt and risking IRQ
latency spikes or soft lockups on systems with slow serial consoles.

Using dev_err_ratelimited() or dev_dbg() here would avoid log flooding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-usbhs-reci=
p-windex-v1-1-e217977a1fbe@gmail.com?part=3D1
