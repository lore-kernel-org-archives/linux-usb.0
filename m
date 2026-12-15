Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348765;
	b=SHZl4NJRDI+itdi8GTr07Eb7XMexi3NJ0NMvMdFcmhv8IAMZMZPjiIJoe383ziOS2nfr
	 YlbPjmH8QYQl99X/2Ba2+aDJSOoMqAJjaIHVKRqGqr02tfkGXgSHoMlypq97ckkSZ6res
	 Pf8yUytE4Xa6ntQo/xbSzKgv/x61LstXyHtFp+PALz2hmHR7MfB4OoPcdvTfzAJPmKkLg
	 lX8Ux+g80iOZJrldLJkOY7WCuJVgb3uN4sOcLuDx1qr8C4VNlAHOaY5jiLUTHLpSQnyYt
	 zR95ZqkIedkrDnW1RdZ058FHFmFEFqfPL3hWFDMwec3hvTqH8l4stLzMTMqHWA4qmOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=iIOhQZzq2MPMD9ktYPPRtdqyvSvfXpZ3b17R0DPsir8=;
	b=MoWECn4PoCdsgcG3QTrhRn7Cj2BdIFIzrfTqBBI2J/48jPserzAHydNfgne0lTzgez9v
	 JSifAuGcwHZKLMr/3rpyWLELy8P25BKuvjtBQivddP72I1s9/zXtC4DDM8V3xDon6J/V5
	 eOeP4l/LkslBk+aclviKJRudhvG8OcAfbO/PZPw2ordPVG81rRZfkkkqr7NvFkRqNsXuh
	 2vgCHGnYI2rAMGApKq0+KfauOKBbM1fKQ+GSqHwvWZgEjLJX6dhzavWmMLJ8FbO0sNYQT
	 E0Wn8Do6NtX2oTJpZdPC0AO3zXHPlUMZk/gJg3+eE+ldiezv+Drma/nvo83YRkw6iWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WsYXHAuz;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25D2606A321
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B25D2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WsYXHAuz
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso462711a91.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797348764; x=1797953564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iIOhQZzq2MPMD9ktYPPRtdqyvSvfXpZ3b17R0DPsir8=;
        b=WsYXHAuzsNObJMBrvRnMlhO6h5MdY2HGkCbiGUn2tYXrQv/53g7YZUPEKmTkCbf+Zi
         tW9+5UWav+YKV1h7lFWoPqP9aLetn2tvWQlJcSWJo1rrMXvipCwk2sGwtL6sokVmhXBm
         HByLnqGe5woHlmB73E/ewbIRIkBhxjtXPZbag=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348764; x=1797953564;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iIOhQZzq2MPMD9ktYPPRtdqyvSvfXpZ3b17R0DPsir8=;
        b=wN8KQ4czALt0/GNj4Zvw3OmXutuf1ufx6vnQ+KqblBWSjTKdM2CT6zE//16Ht3ulAD
         1RkiboNEf4H9IkljqwVsKqOCeSPWDXo35Gz7hHGFsbMyHTT439r8Xe1p1uskOpfNT3vm
         yMI6+GxMTKwY1aJ2rI8Ktsz4hFLkgHAlsljyQ9jUThvu9wXeOlBQiKF7o6N0LLxOdOHx
         zn1aj6rs1uWnaEd+nN93r9paVTmt8RA0GJK9ZN2Sooq5gGbO3ShIm1KUZZ4xsJysK2gm
         pjHfyw9HtKIrTG5S6YecnWLMO1xyX4DltAxjmvM0g5phLTe/rUyX6OB0Dww1FZ8/x9p2
         Chdg==
X-Gm-Message-State: AB4q+uFLxESrqUwQW5GTzHTWsHO97fXGyeLiqKdu5kzec2v7zYbNpkUD
	uhBZIm4hq939ngOErqrU1Ta0o49EB7w98AQrIUu2/b5AayaIXb64Yv1HUbb0/9uLYC/ZCFbYUhu
	d7xiAXgf+
X-Gm-Gg: AZFdTZdblQJwXRoCkZOitgE9PSgB3Fx0KWLCmciGy7wrpBLhccJte7EF73/fwc085hU
	6915evxjZTfSzQ8RcvSZg5EqyDHPAdHGS+TRC7rnWzIkzvMMa/bUEGJH1dA9gLC10spQ696RXN0
	SP8WAU6woaO5Ish/g33BorMeWYf3trubkxkOcbgWvBLVTqs1Jdha63LW2hjdGs382Z47JzYduqa
	pQMYsrCYr0V7pqmD7FmuEK6m1gf5D3PpdScMV5gW65ic2YP8Jt/c2PEphfBIlWV3J9GXBONLN5I
	3m0f9nMxo1AWH2c+aPbXPo4cDJN2kmFlErhBeonnAnPUf0xVtH9gopIvzldqBFUEE4Op73ta/9R
	sV+5C75+oAZeOa+Phh42dxho6GRHJoRVAwcpTDHRSunlfTXpnZrXzSH4eYXULlWf/NpD9LjExQG
	aAs0tHz+PNVutwEvSJJmaD5q76ndJCja7FnzEsemyB3ZkybvSKx/sGno4BigO47tgaTDylohk3A
	VUO+UoNdu0YE/RWlbcY+7ltE5Bu0aRnfyMi78vW8+p8bwFBAAOLG9+jIyr/JAfQWbP4M9Hu3Jk8
	ffMFOviAPz0KuFvrM6t0/wMObjj4u5lwrm7LjoJk5sKcwqeDoF4LU7vnKzYhiSC/ulg=
X-Received: by 2002:a17:90b:5550:b0:3b4:fd89:5f97 with SMTP id 98e67ed59e1d1-3b931390659mr2330478a91.33.1797348763891;
        Tue, 15 Dec 2026 07:32:43 -0800 (PST)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com. [74.125.82.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm4713146a91.11.2026.12.15.07.32.43
        for <linux-usb@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:32:43 -0800 (PST)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so845161c88.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:32:43 -0800 (PST)
X-Received: by 2002:a05:7022:b184:20b0:1a4:4194:fc04 with SMTP id
 a92af1059eb24-1b783bfad75mr2276435c88.28.1797348762320; Tue, 15 Dec 2026
 07:32:42 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
 <20261215-usb-common-v1-2-b8cf586ae8a2@chromium.org> <sashiko-outbox-270951@kernel.org>
In-Reply-To: <sashiko-outbox-270951@kernel.org>
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Tue, 15 Dec 2026 16:32:29 +0100
X-Gmail-Original-Message-ID: <CANiDSCuzoSSq9q5Kk-CyWjgxhWoKjUp+eHqzVaAPXbDH7oy4=w@mail.gmail.com>
X-Gm-Features: Aa3M54pzBt7tTH6x5vX4P6itGAhlvH9kLXsaw0_VxNypDM2GuuOoJcvsn_Mb8xo
Message-ID: <CANiDSCuzoSSq9q5Kk-CyWjgxhWoKjUp+eHqzVaAPXbDH7oy4=w@mail.gmail.com>
Subject: Re: [PATCH 2/2] usb: common: move remaining OF helpers from common.c
 into of.c
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 15 Dec 2026 at 16:27, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] usb: common: moved OF helpers dropped from kernel-doc in usb.rst
> --
>
> commit 2200675333d01e7b84fd0bb795f5499cb78c76d5
> Author: Ricardo Ribalda <ribalda@chromium.org>
>
> usb: common: move remaining OF helpers from common.c into of.c
>
> This commit moves the remaining CONFIG_OF helper functions from
> drivers/usb/common/common.c into drivers/usb/common/of.c and narrows
> of.c's SPDX license identifier to GPL-2.0.
>
> > diff --git a/drivers/usb/common/of.c b/drivers/usb/common/of.c
> > index 1ab134f45d673..73f4ec5c09ce7 100644
> > --- a/drivers/usb/common/of.c
> > +++ b/drivers/usb/common/of.c
>
> [ ... ]
>
> > @@ -41,3 +44,153 @@ enum usb_phy_interface of_usb_get_phy_mode(struct d=
evice_node *np)
> >       return USBPHY_INTERFACE_MODE_UNKNOWN;
> >  }
> >  EXPORT_SYMBOL_GPL(of_usb_get_phy_mode);
> > +
> > +/**
> > + * of_usb_get_dr_mode_by_phy - Get dual role mode for the controller d=
evice
> > + * which is associated with the given phy device_node
> > + * @np:      Pointer to the given phy device_node
> > + * @arg0: phandle args[0] for phy's with #phy-cells >=3D 1, or -1 for
> > + *        phys which do not have phy-cells
> > + *
> > + * In dts a usb controller associates with phy devices.  The function =
gets
> > + * the string from property 'dr_mode' of the controller associated wit=
h the
> > + * given phy device node, and returns the corresponding enum usb_dr_mo=
de.
> > + */
> > +enum usb_dr_mode of_usb_get_dr_mode_by_phy(struct device_node *np, int=
 arg0)
>
> [Severity: Low]
> Does moving of_usb_get_dr_mode_by_phy(), of_usb_host_tpl_support(),
> of_usb_update_otg_caps(), and usb_of_get_companion_dev() drop them from
> the generated USB Driver API documentation?

Will address this in v2 if MAINTAINERS decide to move fwd with this
patch (instead of only picking 1/2)

Thanks


>
> Documentation/driver-api/usb/usb.rst only extracts exported kernel-doc
> from drivers/usb/common/common.c and does not reference
> drivers/usb/common/of.c.  Adding a matching kernel-doc directive for
> drivers/usb/common/of.c in usb.rst would keep these APIs documented.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-usb-comm=
on-v1-0-b8cf586ae8a2@chromium.org?part=3D2



--=20
Ricardo Ribalda
