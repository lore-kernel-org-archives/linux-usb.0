Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796963540;
	b=z0QiIbpI7gxvNO2gUJlIzQ4LEMPAYIGxx5nGKitBSJR/hkeLCUuQ+0Y5q5uVoVuxFtAe
	 eujF3tqDKO//2+oTmb/H76hBJM/FQ7DQbm2D4aMRH9xUs04ftDWXDgErvpDlb3SwgxN21
	 jV0e3JB2W/d5ztjJ1jAigWLqFkGVvZKD0V0ABWHO5d3e8YnrBOKYAHHwslpTZJ3Sjleda
	 SfA6squK9g11xV0w8ecDYNSUmQUE/XI5qKx/Pt/1osm6YqD7R7CwRnjFSUViOOTK8K4dQ
	 9YJeINMTY+t7Vl3q4FSgRYjJNB7U20sncCjaF4fGmK8tjVKW6i2HD5rYxvgVo5wta3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NQNmx8HO9ndDnX4llHkbDP0i2IEMNGbg689exmeWNEs=;
	b=jhJvxl28dqMr0lCNVdeEzmFeNJWr1M+BeVjPuPE2OdMzMylYPb3SXprvtxeCT9RItnYP
	 J+UN9141If/NhIw16KvD1WgTUSrcWlWwjCmdHJIrZv3nZSiWn98JwZC7Pgf8ZAoyQEi1p
	 hQnzE7aFNqHvUSgxohSUsmSUXMw1T999tBWaopOWOVE8FToiy3rt2xnUzmWiaSuTm52Yo
	 Jx+okvh+NizJskdTpDhT5D3+kH3OiPtnmF9F+T5qn2X0zAE2PbQHd/WfN+0/JjAuea6BY
	 kEOrCbYe9jA0mEDg9U4B+j7iyy+1E25qQ9Z6k0b1ElT6UgzXBX6KpCm6/CCyuyU43eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AmWGOWYI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2F4606A335
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 04:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB2F4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=AmWGOWYI
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4d86f5328so4225497b3.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 20:32:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796963539; cv=none;
        d=google.com; s=arc-20260327;
        b=ko2OvUhpePuShm9fYo28UGHzd+/dMha9Onmv0u/iY6JtdCNxv7VItUXanqXt92O1VO
         rXJP55EgQiLsh13xEhXJ5F4HQPO1LMPIiNFU++C2RzKU6xhrr2gd2Hvw0IBhUy7o09xc
         kLhzbEMqkt76j/7JJIklWstET7oVHVo4+K+6dt5IHnjE/nxSl3WBcAdQnnsSIE0BMgxR
         QkEFdBcDVB42YXMvldttGWkF+DmvqC449zP/3lEElAQcSA8BC83KeKEpcuD73jIRrF0e
         55FY5govGyARPYNZ6nBMdsqd0U2B0nU3I4WFm+DM5gKmEwBt14MY0j0MSo7TTX4e5FUb
         JDQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NQNmx8HO9ndDnX4llHkbDP0i2IEMNGbg689exmeWNEs=;
        fh=y0CkStbs8s7Bp+H6PVkE5VL3o2Y0fxf6YPoChOb/lKU=;
        b=cb+H1DBoDE2GMRB4btSJJK6+Q/YqOpb3y42dfEAZ1sdVGi3xeFiiEaOPRogejIBJqm
         0+n296uM0Aks1LYC4OG+icMhMAb3vdBXxId99BHIWhV80dgk1xS+M4MHsGsKW22zPIIy
         GcRNC7LQKsWM4vT3bbD2PDEqZvmMw9lRyO7VJ1H04Q2twOysRNqJQejKgw8Wpbe+IO6J
         0BCzm0omHFcENgIrQhTND970PZ0PODSDPfNqiDaWZ5wlUKgWM+0JelhuT8WR8KeFTnNI
         NEZGpyWibnyUTssMybBcAWKt5u/EbgV07zpWhLOle1v+cEye5GqvNsGMTi4HJPSbaFTA
         3sgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796963539; x=1797568339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NQNmx8HO9ndDnX4llHkbDP0i2IEMNGbg689exmeWNEs=;
        b=AmWGOWYIAZh6jOZWFwJ7uZJBu1SoxAU7XPq+U46JLBPWJDp04MaLsPKk6xYNW8N0jf
         CF13yI2dowDby23Cf06d89LXZPh5tMrZD65Olm5SYgHMnnW4Jj/StU1jRYS/heDpvhc1
         bmvcW7yvvLT1F+4nItv0w6EumoF1d+GBA8nEI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963539; x=1797568339;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NQNmx8HO9ndDnX4llHkbDP0i2IEMNGbg689exmeWNEs=;
        b=x7yYThndA7wjHUR5JNyN9hTmNyD7iUxHYRuU/SzSrtFHs8KMg74WmF8GT0bYjlvxhP
         EWF9fk+aMe+ECvp1ncawgpSLgOIQDG7/fF32No8ae1oBoUBXQM6nb02UvN3roACZe9Hv
         eXCil8W8dlXqYZL+G55gLpF7iiVlpK+sq3Q3wNZ/99fqlNTJZSz75d86ARQFIy52TY9d
         9Y/T0UrF1nwg03lBCmBJl1ZNpRltXiyqp8Szv7pqq3TfhNImbodZ/ThijIqAYSqTShRk
         8PZv/FVFtg0LfkcqoJUMmd25FlDuEXxlxGpw+Z1r/ruVpIEQFpddG01jMnV7z2O62T2a
         2amg==
X-Forwarded-Encrypted: i=1; AL+hErEVvC8fRtmHY/wKIYmvy882aN59p33CCqF25dJDbrOO/HYEKBhi0VBr3dhyrJHcHWKyOd7v64YY2GA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sIOB/fXy0k4QKIH1xiHhLxqLem9KcxDd9V7WijwrSvus9BOB2
	4NjyYxEb6AqsO9jYcPHp6bjQGgag9v+00Cu0N5yWIFzgdGnmdFGSP/OpqrHt4Gj8zDLsXZLWIB2
	2EXd6WjuWpemJykHT106le5ef/Gr/PVX/hQKReNEW
X-Gm-Gg: AZFdTZf0385TxQKfFL5cHU4q54DGqMeFUDeskIMF6i+ZsRPBo6mCuQinEYj9gmwkPkz
	hVAjqlWAUA9Mjv5OIIKz/0k3MMBmVh+L2JiPKvCAu+H0a/OexMtmOyhQiejUCArdOlrl/ybKiEA
	KSx+g6igYY5q1aBctQZPnrUD46mEZO/uPDS4bLMRankC5bD3pmbA7Iy3kUFOzfKDzUraOyrHF9O
	/6KsLZ1/9QT4dqVDJSHi0iWcnHL8XdN+UCL/tBV0PH90VwrYKJQVmOeuC/f0nCEIno3ClWlBgMY
	3u/7NYYQqq/KsyFqZH153M02/gGRUjzJ3JjbUjOKnMebIAjJrcsN+5m+USV4BNUwVgoUzkhjNlq
	bzeM17IZuYjUm7ABjCUmmGDNcv0V8oOpGbkhsWZdSo9c6qZr0LNYYGIktV37PHuGfiTVMLeLPrb
	XEB3aVmCGm
X-Received: by 2002:a05:690e:c83:b0:67d:aaf8:956b with SMTP id
 956f58d0204a3-680500ac3efmr945538d50.42.1796963538902; Thu, 10 Dec 2026
 20:32:18 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ4-Ew@mail.gmail.com>
 <ffoqr6mve6fh3btfob5zffakx7w3mnhmb3no7emgxtihghossy@khjz2wsezkcd>
In-Reply-To: <ffoqr6mve6fh3btfob5zffakx7w3mnhmb3no7emgxtihghossy@khjz2wsezkcd>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Fri, 11 Dec 2026 12:32:07 +0800
X-Gm-Features: Aa3M54qsu7g81lUbf07P4mwADEyEKp66maEWXbMF2us7SQ3-F_r8uEXRGZozVyM
Message-ID: <CAGXv+5FKu+Uxjpz+AquEkzakWT6evydf+iqBZ8ReNuzo+NrSTQ@mail.gmail.com>
Subject: Re: GPIO_SHARED_PROXY default m?
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, 
	"open list:GPIO SUBSYSTEM" <linux-gpio@vger.kernel.org>, linux-usb@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:00=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.o=
rg> wrote:
>
> On Fri, Oct 16, 2026 at 12:52:04AM +0900, Chen-Yu Tsai wrote:
> > Hi,
> >
> > I just ran into some issues with GPIO_SHARED_PROXY=3Dm and onboard
> > USB hubs with shared reset GPIOs causing infinite USB hub probes.
> >
> > My device has a USB 2.0/3.0 hub connected to an xHCI:
> >
> >         &xhci {
> >                 usb3_hub: usb-hub@1 {
> >                         compatible =3D "usb5e3,620";
> >                         reg =3D <1>;
> >                         reset-gpios =3D <&pio 44 GPIO_ACTIVE_LOW>;
> >                         vdd-supply =3D <&pp5000_a>;
> >                         peer-hub =3D <&usb2_hub>;
> >                 };
> >
> >                 usb2_hub: usb-hub@2 {
> >                         compatible =3D "usb5e3,610";
> >                         reg =3D <2>;
> >                         reset-gpios =3D <&pio 44 GPIO_ACTIVE_LOW>;
> >                         vdd-supply =3D <&pp5000_a>;
> >                         peer-hub =3D <&usb3_hub>;
> >                 };
> >         };
> >
> > I have:
> >
> >     CONFIG_USB=3Dy
> >     CONFIG_USB_ONBOARD_DEV=3Dy
> >     CONFIG_HAVE_SHARED_GPIOS=3Dy
> >     CONFIG_GPIOLIB=3Dy
> >     CONFIG_GPIO_SHARED=3Dy
> >     CONFIG_GPIO_SHARED_PROXY=3Dm
> >
>
> Would the following work?
>
> diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
> index 221f48e6c2768..b9fc4c1891268 100644
> --- a/drivers/gpio/Kconfig
> +++ b/drivers/gpio/Kconfig
> @@ -2224,6 +2224,7 @@ config GPIO_SIM
>
>  config GPIO_SHARED_PROXY
>         tristate "Proxy driver for non-exclusive GPIOs"
> +       default y if USB_ONBOARD_DEV
>         default m
>         depends on GPIO_SHARED || COMPILE_TEST
>         select AUXILIARY_BUS

Yes it does, but only for configs that don't have GPIO_SHARED_PROXY set yet=
.
I guess that is expected.

Consider it

Tested-by: Chen-Yu Tsai <wenst@chromium.org>
