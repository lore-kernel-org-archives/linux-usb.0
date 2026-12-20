Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806114;
	b=S138yBGeBu9PK9y5EoSNitX/OIIBWeqDsNIZjymKvTXpUj67R1tH7r0Q/y2g0y9ID7ZP
	 vzvypPCFY+7uiCywleF5N7v5HalLg44OAtcn6Fa1bjTrk+KBBtKHJPJynlGPsg25BIGH3
	 TIbLs8wFP3kS1+Qnmo05MWMbJsNO/S2aH7CMRrUb/eUF7CP2q57NmK3rbevijMTZf1Ocd
	 3uX8/byO+naCSp+noZkAuwoOboYO5eLwwsw63F1bWD+HD8sNxK181xnzELySNgEYEsy1U
	 fJe2ew8EIc4tZtxD/AJ9GRWORHwEXOIH1a+KDmAK+6vpEZJMG/Qmg0zztGm/R+3oyVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2YbnP9xKx4i5kTOJrlJqHdJmW+/f64C7WAGiZLnp3F8=;
	b=LRHAnapNIqd4I9YaorvmCoSAs3EGQbSPiRwyHSc+sLiLUdKovm8ek1Hf6HZRMqeZiMPi
	 anHlJWOhp82SHuslUBSKH7u74tQsHouewZo8fHPuGzJucNE0HXDmqqGiTRpOAjPbFUEv7
	 +ATjoSNkAZLpfIStjwjpnRTRbLtSuwaJbdHP0+JjtR3IwlEAsFOhQlCZYCLPCVVJac9P8
	 KXuGpyqWqXV8krn9lnOlnFqGWtR3MVf4Ph/eRH4Kzhjk1MSwZdx2409rzNH58Gcvdbntz
	 VyG+614Qh+iQ13o8xku8NfZeOAk32DkPhJ259nzXyd+cbw8IP/i9avfFa9hHNf8Mwhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oca4JBq8;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633A0606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 22:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oca4JBq8
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd81927addso28423605e9.2
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 14:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797806113; x=1798410913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2YbnP9xKx4i5kTOJrlJqHdJmW+/f64C7WAGiZLnp3F8=;
        b=Oca4JBq8cPDp+uF6S+51TUHF/T3Hk5iGrtrIgjwPAW/z6NwtkgnEDyI9JWDwnnsmc1
         oAdhI41dIAA+mElS6jzGdIX6KV++7pEfIeBZQyewtqff3iwBtvhFGzhBYjJGTWYDffve
         EIPTXObOrkBDeJRN4/WDCyTUpzD+XoEyIS9bV7Goe751+PNoxTXAGINUobKmuPeiWDQG
         i3XRmdwpGQtVheSlwEBj+rw5x/BhMHoTUcIc8FS7iQomT4wtHPYQ5Xlpg16t+P2u8VwL
         BA2O8sCdVhW0BJjPTyabCk8gaUC4iQ0N4r51j27rvrndDQA9GsbuNHOdunFa0xZalSZM
         NZ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797806113; x=1798410913;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2YbnP9xKx4i5kTOJrlJqHdJmW+/f64C7WAGiZLnp3F8=;
        b=q2RExkdiaNWYSE47Zcm7SOWAkw2ea9hpGAUlyOZHF3j36BC1s3vYAfMvWJf0Vciau1
         UvPj2uAaNhkkaN73t2QTRweS1ftaKf3SCiQDkpduli5BxKsjSwxk5YE1ahMYg1JWDDdh
         A2iyJ0/Z3wm/B0mwHlwbNXvfaesP+CgVAnu/jCAVFfVH0110sjeWN6TNfOWKFOA+fbvI
         KTKykhDml+Tb+L6I/hYqEiKoGkeixlQxA6hzXQrOOrwXqmlleu0idzDfWqIMV2y5RZh5
         Oq+jnvv35FsZ0uh0RIYLQ3CZOL5cgj0qUP1UpTQAFwYIyCB6B5ZfA3R6QLjjbPSJ4ecj
         Z7fg==
X-Gm-Message-State: AB4q+uHbdtDUVKfiP30AgDD28OYv8VH0+6qndcKg8jeiySfHoPlMmbOR
	U4ckeRy2tITjCu8pSGw4yvOleNpH98551KOx7n+naN/GciiiXtzVwLGI
X-Gm-Gg: AZFdTZe80jo5vEcyRgGrGT7Ma38cXWSiPcPIRwmZ/E6i5NN4xdc/6rs3KOwMJv3SWg3
	9cIEllCSEI3i6HVBwLaUoCVY3R59hL+ym6hWkPtSGgOZOaK2Z824i3snzcEeBwf+qh5liaS1rqu
	txaDhT284PK/Ryj0FX6iDn3vd277gw2apdPBjBeeOP9Te+icqAjq/YTup8qgWjIY7ivrn3CBVVM
	Cg/gFO1IsA4Nl4/XhncA1zcNFfcfBBPY4dd+qS+dt2/XFEuTkNO0UcLKVlk1iiPQCl3HEzwvTag
	fKI1Cm21wMpZXpa8recLlUp7D90BTMXxOFz8wZxIn5VFJkihIWcPlNWn7fJtDICz7j5Xd6wUFlW
	o4BHMjWrKrS58Jfk6k0uN82tGCX52fVnuCBn8S6OOSM0iU+6cTn/0PKp9jeXlhcMFkGgtTyucRn
	Nr8jltzO3Jnik5j8wCP6yEEMCAi3+Xjr94UHqbx1T9/3LCHmXV34iO3tG5uzpz547Azted/6RmW
	SqYdxO/VyjjnQVDlmbM2LV2Ingk1vpfu2ONRhaA/fOoS3XO8irL/DJUf3JYEGrrjAy7MKM60pDs
	Ce+6+F3lkSpZHekSLeub8WPReZ8XDDWs4gra9H387/CMcpKH7RvMLbv1QUvFEJc=
X-Received: by 2002:a05:600c:5395:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdb7cfb252mr52595715e9.20.1797806112550;
        Sun, 20 Dec 2026 14:35:12 -0800 (PST)
Received: from foxbook (bfi180.neoplus.adsl.tpnet.pl. [83.28.46.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm168885935e9.13.2026.12.20.14.35.11
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sun, 20 Dec 2026 14:35:12 -0800 (PST)
Date: Sun, 20 Dec 2026 23:35:19 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Michal Gawronski-Kot <michal@gawronskikot.com>
Cc: linux-usb@vger.kernel.org
Subject: Re: xhci_hcd: AMD Matisse [1022:149c] dies during S3 suspend entry
 ("not responding to stop endpoint command")
Message-ID: <20261220233519.1d3081ad.michal.pecio@gmail.com>
In-Reply-To: <CAHLUh98x3wMb7nPv7DaKisOAhkZEzXp-ezKdfBOsHji8fSpe-Q@mail.gmail.com>
References: <CAHLUh984ekPUaovVqrUaC7=6Uzf6kbRoYHqf26sj2m6raqGWOQ@mail.gmail.com>
	<CAHLUh98X+CsOfJ+GPsPQb_VF8hPyrxfsJUTqQq4J1-SK=rErdQ@mail.gmail.com>
	<CAHLUh98x3wMb7nPv7DaKisOAhkZEzXp-ezKdfBOsHji8fSpe-Q@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi,

On Wed, 16 Dec 2026 16:42:58 +0000, Michal Gawronski-Kot wrote:
> I captured xhci dynamic debug + trace events across one failing S3
> entry on 7.3.8. Sequence on 0000:56:00.3 [1022:149c]:
> 
> - 7-4 is the USB2 half of a Lexar Workflow HR2 hub (05dc:ba08). Its
> USB2 side has nothing active behind it, so it is runtime-suspended
> (U3, remote wakeup on). Its USB3 peer 8-4 is put in U3 during system
> suspend.
> - 7-4 is then autoresumed for system suspend (power/wakeup is
> disabled, so the wakeup setting changes): port goes Resume -> U0, PED
> set.

Makes sense so far.

> - GET_STATUS (bmRequestType 0x80, bRequest 0, wLength 2) is queued on
> slot 3 ep0 and the doorbell rung. No transfer event ever comes.

IIRC, that's the first thing core does after resuming a port. No good
reason to fail. Is there no extra Stop Endpoint before the 5s timeout
elapses and the URB is unlinked?

Does resume only fail during system suspend, or also with

  true < /dev/bus/usb/007/<num>

where num is the device number (see lsusb) of the 7-4 hub?

> - After the 5 s control timeout the URB is cancelled: Stop Endpoint
> (slot 3, ep 1) is queued and never completes:
>     Command timeout, USBSTS: 0x00000010 PCD
>     xHCI host not responding to stop endpoint command
>     HC died; cleaning up
>     Refused to change power state from D0 to D3hot
> 
> Hubs on the other controller (07:00.1) go through the same
> autoresume-during-suspend on every cycle without problems.
> 
> Also on the same root hub: port 7-3 has a low-speed device stuck with
> PR set (descriptor read error -71); it never enumerates.

Probably unrelated.

> I have the full trace (~130 MB) and dyndbg kernel log and can
> reproduce on demand, so I'm happy to test patches or collect anything
> else.

That 7-4 resume sholudn't be 130 MB. How much is left after removing
anything before and after? Can you reduce this size by stopping other
devices, praticularly anything audio and video?

Is the dynamic debug log also horribly long? Or can you send it?

Regards,
Michal
