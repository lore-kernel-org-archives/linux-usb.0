Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622632;
	b=UIWiM3lOvraRvUAFzeZ0OE6YqCOZtY5DU+Y2/KI3WBx6hlM+44IxM7huSgfZRDt1Z9iA
	 aawHbwfMbbtKvgTK5lSeaOMSlH54DqOLLq8hHg1802Te+rQy3d/Xx/dhYl3Ax1kb9j+XA
	 zTknE8fDeqA1qsJsm021zoVofft2KmbvJRtp1UBb9habUTpW+me2Noll7yxa+Q8MflQf+
	 0RAVlGhEu7L/ZsfA4X/Rn4MzMAazur37c0MJIXmpGIwm1R4R5KRlBiVut/dsK+Jva92ZL
	 1ZzvyqAmxC4XDGCMDPzIpMFWJrcKV7b71j5WDzyEx3FiHkzMqch9wTSxHQfNmuUMDrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
	b=nGVgYrpt+0gMJ4k08lYuRQoSksN/BaMOAhI8mRDqngkCQMIIZ/E2wEm/zPiV54vkGAlr
	 66r2tHzp84yFGPZr8jlSiQ5EgH3ZO98lvAxC5Jz01Rf0fWA5NSYhp//q16vGpJ+QQc8It
	 p3I7IhRB1i03HI0bINIHuvnKsLJgZz+hyyUMGcXU7JZD44ZL4EDc/v4xa7NJhWEfDo2CJ
	 6gyzB3mFcr6Jo2Wbm8n8hjeI4pxwddP0ey+B4ASRRiL+X9q+J/MEqW4r+MTZDS0shA6Ad
	 xLeOkzYgf7k4mRGcPgGiBO62vTXtaBnBbKgn7I88EmQXPF0VcvdcWv7j+YnMmZNcilA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Vb1HqdzB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357ED606A32F
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 19:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357ED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Vb1HqdzB
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04bea9a93so18258815ad.3
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622632; cv=none;
        d=google.com; s=arc-20260327;
        b=mjQe/v0AmnFMrrntxH9LgCmlOOVOsj+NiMoR0GvRoi0An9lF+KW93pZz7CLjRnCzuc
         jfqHibSjli4LQNP8Y/6PItLSk+YLtSAyD3RVZSWLDnoEPcltFDvhXgD+z41qdpn3JLhg
         Geb+CbDX76pJmVQimBjKMNsYW3FtLU8SUsa39+X3w+QqaFrNl1sGwE4mT22O5z8DD38k
         6iiJWUgACpfYvL7Taj7rIDGhP3W5XcpaEn47+JZJCP5w5Eu05sMx+8a/JylKuM1a2n56
         NTnQY2gamEyO4UzsQCjosfDT6RVKsYx/OJr1Q1LttyQqkNQvLeSlHa0dI2/LaRKWPRgD
         s+Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
        fh=D+jtJP91075Rpa6ZvZoHFlZR5mt76+BcICCnsG6GkdY=;
        b=l+VylmPZnPyZDyt1LJk3S1dQ0ehIkmuNnwrucpWcMELJlSssIHqfDbz05rGtszQdd1
         /FJgN2a9oYnOl7tRDN5M3IUIAg4f5bZqpVQUx6NDHJWRdgcBGeE65YSWctUs9t93XNre
         M3BUjHq8GA8XhquY90K9z5hMYhFsj8cA8S0TFvK5k9D2oafaaLxk/s9QY6WorO0N6Gv6
         8qjqHuIn5AcLf9rC1E7dnIKOO7pTe2WiS2WpX+7yEDlhlhwYozyManucO09QTVohsnwc
         7wApxh5EabHIBgGuHlybyViTt/ZEcl8EPH30iFY4LQQCLctEqpQSLzUxMxLM1fwXh0T9
         Z67A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797622632; x=1798227432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
        b=Vb1HqdzBj/vDc1hL5G/sBy0Mw1mF/T5Chbcy6PKizBh7DaikavFzJxyvbNbyxMeoRI
         txhxWYDViIU8lAJpjf5jS9ValZoGv8GfOaCeO4A+H2kfxP+fZIfHbadstbf0N3UaEQhZ
         Q6wPIEiHbzYD2iWStLGab8KquqgEx8o3DiLQ37tNEu/crGv+H4UP40MW9TAd7Lm9vGDm
         vS8QKKR5alkeKThgKcAbjpVool/1grecB4Vnu5S/EtHbOo/Tzjf7ql7YoVmMnFtauXNn
         TzsLTShgJIzcWkLz76gUkwT1KG4Z8EImUWmTXDSMoZ4RluchPsbTW4jpfiXQAbo65xx7
         l5Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622632; x=1798227432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
        b=Pd35wK4Pm5l/wiT3Kz2yHnr36gyzF9/MrO+Qr8pA4uYut2y0M42RRkKl7nMT9px1+h
         eRbR9/Oe13eHZMV///HeXHQHbCouk5wvmmM1FpihfX76YY0kBSM2GrlnLpJK7SNALOz6
         DjiwfPQgmLXeeojgZSfxQU4gU58gjv68Y1w9DucXZo7H8E/omcPkErqBhihEMfYVcJjm
         xtZKqqrVp8WCy2zHgDt+GO3xPzSvQojz1AgymqA8Ru6Nlyq+kXPcyowH6Y/GOYDG+mU2
         2WoHgeBzy6apUJ70ThngVRhMXonLNJqflKR557Fuy6AB6S3x2NsAcya9m4eDdUWqlceq
         g92Q==
X-Forwarded-Encrypted: i=1; AL+hErEgcP6dnVrcwGGHyKbct2KiNEgUuPl5ajRnPJYYRZ/fZVNKRabhJIOXS0C6tW6FqQ1SYIaRnyyG6Bs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxu777y6cMKHKzBC42+NYBA4iOZ48pDN9/f/iGYa+NiudwJRD+
	8pnARjr4W99fIwhdu034n91U3xG5uN3MqoB4DKn4Gwk56k9OnsDCs1YeTR6md0HWED2N89w306O
	tj9edFBswpSmLG7qWaaMa5FzvKaY3e+naM+VtlZ13
X-Gm-Gg: AZFdTZexxP1t3PZPWBuPT2xPt2+aWV+E6vnF2YEgqKE9BBwANWJCGvijmtd0o37LUfx
	OvUHDqA4n9VJNI40PWAz6nMRgtkN93hLJ2nww3Ye158Ymyh30PB1wi3hTYLTq8LUt+YHXqe5hcA
	5AXX3QwjK9mKRGOI1CE7pHjBGD8RATmJcH7vPtOZbXHk7abfaXH3NM7eW2T+tqxIxX9+b8CtsiA
	93DfXjPRlmvKZsBUEKlf49WuqFTSVjQ0QJ1ztJZcQYk52KRO0RvwPrrebJnpsPogFwngVWq+wKi
	Vhwhv6S/ZHjh7FLvKid4VOTlH5RmcsQpQS/XcGsc4K2tr4q6mlty2tbcmzv2uNPLWjpFKVm8Vaz
	3gLkQ5gJZyMtJcbLl8VX6DB9M/oAZCxoBXUMN+c1D3Kq1vvuwpeYxFZQGaXKfaw0VAncnsi+AZh
	0XTzfr20tEHP/J
X-Received: by 2002:a17:903:3245:b0:2ef:cf8a:622f with SMTP id
 d9443c01a7336-2f548b6ea15mr61250205ad.17.1797622631697; Fri, 18 Dec 2026
 11:37:11 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218071613.496639-1-xmei5@asu.edu> <9652d2cd-43b9-418d-b443-092c9796fccd@lunn.ch>
In-Reply-To: <9652d2cd-43b9-418d-b443-092c9796fccd@lunn.ch>
From: Xiang Mei <xmei5@asu.edu>
Date: Fri, 18 Dec 2026 12:36:59 -0700
X-Gm-Features: Aa3M54p8LvGvwefeFlNf-ThNmuyBz8q06VMrXokvwySvXFn24K7qLK5EHClMuAw
Message-ID: <CAPpSM+SdY5BQTN+08PDN_6_YgpCo5KcnAeU9eVD477asa4tZNg@mail.gmail.com>
Subject: Re: [PATCH net] net: usb: lan78xx: reject RX frames shorter than an
 ethernet header
To: Andrew Lunn <andrew@lunn.ch>
Cc: Thangaraj Samynathan <Thangaraj.S@microchip.com>, UNGLinuxDriver@microchip.com, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, co+aeef9ea503bbb0ee@bugs.sh, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:44=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > Fixes: 55d7de9de6c3 ("Microchip's LAN7800 family USB 2/3 to 10/100/1000=
 Ethernet device driver")
>
> How did you decide on this commit?
>
>         Andrew

Thanks so much for your review.

Sorry for the wrong fixes tag.  I blamed the touched line, got
7f247f5a2c18, discarded it as only a partial check, and fell back to the
initial commit.

At 55d7de9de6c3 the frame is skb_clone'd into the URB buffer, so the
over-read hits device bytes so no uninitialised slab.  The leak needs the
fresh allocation from ec4c7e12396b.

v2 was sent at:

https://lore.kernel.org/netdev/20261218193514.1371508-1-xmei5@asu.edu/T/#u

with only the fix tag change.

Thanks again,
Xiang
