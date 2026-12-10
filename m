Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872844;
	b=3MHGLZvP/78cxVHP9daqm0YmDK9NAeWsQ3OuLvlMNg3vNUHz5W3A1lwn2BeqqqwOJquk
	 MKGjABDT8LXsvC1RsfrvZlmEaYhmqTDORf/bwZVzxC9TYH6W+CXauQ6NY8UCWHXUnpJQs
	 Yn+87SG3xp3xXKJBmpzD60z1tfmfZ+XjJV/Q20pktY015/vg7SCSjz8giyzSzM7n7YZks
	 V9+o4xhxlHDOmXqFCv3QMSniKCjRN6eCuzWqlLR2ctrkXx0yhxd7i0DRaF+v5EDVlKwAc
	 AwBs+dNA02vecCC57ScDZH6ErEhDNrpsje3QaT+ZEFvYqnqLJv3Nxm9qiL3k2UyzKjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HGUYykGVbgHTb/GfaXNtUg3tI1szCo3XNoKhRQ09k70=;
	b=0pjhqADMKx50w16Brm4Z7HyDpjdwLWZPFZmO74+EJ3BhmhaGrdsCdDTZvtYROHmYtgWm
	 v/xDnf7lX/jz4HQSdXI3oCjIM2yvKYLU76eZIrF4mIpaUh+Q3t28boAffyDx+oFxSCA/Y
	 xRYZ1+H2mhXZAvpwy8fxAvbnBelWfIdN2lTBi/a6eDSwncf/sBfW803PyekzvVy1F7TXT
	 zU3Zx6gd+N/0Wb68XsuomPjLueAS9+Els60SUJqJO+HKKJN2MBQjP4qs6b1CZ3anBsxan
	 qKvmuQFv9duFLRHSwZU3eAAkvKBURLPd9qZF75K9NfC9c1IvlQ7E41XcnpSr7iAfxOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WlvgUWNo;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB27F606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 03:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB27F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WlvgUWNo
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f03f3631b2so11487105ad.2
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 19:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796872843; x=1797477643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HGUYykGVbgHTb/GfaXNtUg3tI1szCo3XNoKhRQ09k70=;
        b=WlvgUWNoVtiPWJ93+PVD/JrBsYqZx8v+wZGX07eYfUyJUdXuazR02h2pmuPx17HjwU
         seazJU9EfWbE27Y3XC1Rx0UYD3cln9QR8f+ShetCg4UsxGesimvPV7xygf6OL0C+Ojr2
         kaOXDI25U9R5sEEBgSvUCNDCMRgDPUgJ7Jwkc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872843; x=1797477643;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGUYykGVbgHTb/GfaXNtUg3tI1szCo3XNoKhRQ09k70=;
        b=RL+oqAa3DEkykT3RLTc81G/bdIzQKCuKvfAOXt0JHA6JWKwKN5s7aFqqkI8c90IJrh
         ObiNV757zAGjbXCZYQcIWpnlgKwQXGW/aSBBBIWVZ0ahY/X1S4OGwFHP6up6sWHQz4FT
         COQ2Rpu2/Xe3Tlyo2u2uyc9bPN+fyj2qxAejOhVtiaH+wvaHBc3hWFKNci0oxgs6rMg1
         iSVK1UceS53C6gcIp0+utidqlUzhbp/jseBtm9sTWpU38VOG3nmmvG7JRewVZgC8vU+9
         6nD/pTUauiyLRVbB0MLJe+si06XB2hpa87zLsYIYcvhA99FHctVnk21iU9d8zPSmBO7q
         bKeQ==
X-Forwarded-Encrypted: i=1; AL+hErEpWKNVBs9UiWWFJBgm+FB4b14ehiSUFf7yVeOI8gTkD3ebrEafJOK2elA3yLO0EpyFsRyZVvRYMgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uErJ+uHb7g6LHyPdhS8et6KCONOuykeo2QCjRctut6HI/Br35bD
	L73Dv4ejxXieX82cVs2yM5B+iIaQFEftAGrYat0rWG3FMFxcnr1+U0mBzvD+mPUC0Ixct4D5rog
	q+KA=
X-Gm-Gg: AZFdTZdutappWtE5fsChTa0Ubmgy7lTZC7uPgGtCiFuCLbSpE18IjJR8qAKDZlfb0Tr
	iNKkQysj5HuLjLoxFkgdN6zXyWCwodN3EceEBmoGbGDxU4ZfD0Duz1LYAOwqXmZjME0I1dLgXfx
	Q6yACh1O1wN6sXXdMikKmgBxC5MO5VV8lNAE/2yEYvLBBaDvIIynbcOTzcoqNaQjSk1RLOxz+/r
	UjKCzwZGhzEdV3yd4kums5zjDEXcR7IuLrNvBNwv+0JZLOKRs7dmB56fCu6ycaD7mgo2PWSaCPz
	NEa6lRMpM2zghwPMajyuZkt7AZ9TnakRQwQ4hyRZK7pOs8pxL/lvzzzVt+jnoe1Yna9m62WFbWy
	QzwbQG2A5LimB6b4JBWY9Sp8926lr2577JhUVtlfRjzVYtNQJZgZFQV2e0ayExOwHecsFw6FT/i
	bi64ySO/zz/TAyNPnxQozeLmhalKfW2oIiTVI0KyAglLWkxWqzdZS8DffYI3eTwAY4h15dJbqSl
	YhInWWMoiJNkA6gcBplOgyVWg4FUxbMe+MSaRHzq5w2IyvAXZLBrOdB1Twj8Q/3FV+v4z97yEBP
	CRB7o8jQfT3kbygpy8f15wW6+8/ceUKpMvvbjKbHeNT4UQiGL9ySQqNUGIn8nq1hd5M=
X-Received: by 2002:a17:902:d48f:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f42c5758dfmr45035435ad.66.1796872843037;
        Wed, 09 Dec 2026 19:20:43 -0800 (PST)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com. [74.125.82.173])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3ddc8fsm29083985ad.48.2026.12.09.19.20.41
        for <linux-usb@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 19:20:42 -0800 (PST)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so2527542eec.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 19:20:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYxwpN0ibYricqCltIOsigTruMOCl+T2X/e/XkbZQ598mDtLdsp2opZ57ykRix4/u8Or5T0rRkM3I=@vger.kernel.org
X-Received: by 2002:a05:7300:4718:b0:36a:15cb:30bf with SMTP id
 5a478bee46e88-389bc5aba63mr4807573eec.13.1796872840301; Wed, 09 Dec 2026
 19:20:40 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com> <20261210025628.3190701-3-liujianfeng1994@gmail.com>
In-Reply-To: <20261210025628.3190701-3-liujianfeng1994@gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Thu, 10 Dec 2026 11:20:02 +0800
X-Gmail-Original-Message-ID: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
X-Gm-Features: Aa3M54oEGl7hwe1ZXcprhQMso7n3-aW7Uw9CpgfgYJMFv3VE7Ch0j2HblhXSB9U
Message-ID: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard
 MCU support
To: Jianfeng Liu <liujianfeng1994@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	lujianhua000@gmail.com, Alexey Charkov <alchark@flipper.net>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Matthias Kaehlcke <mka@chromium.org>, 
	Rudi Heitbaum <rudi@heitbaum.com>, Svyatoslav Ryhel <clamor95@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:57=E2=80=AFAM Jianfeng Liu <liujianfeng1994@gmai=
l.com> wrote:
>
> The Elish keyboard MCU (3206:3ffc) is hard-wired to the application
> processor and needs two supplies before it enumerates: the 3.3 V rail
> and the switched 1.8 V rail. It is not a hub.
>
> Register the device with onboard_usb_dev so both supplies are enabled
> at probe. The supply names are vddh for the 3.3 V rail and dvddh for
> the switched 1.8 V rail. Non-hub devices already remain powered across
> system sleep, which is the policy this MCU needs.
>
> Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
> ---
>
>  drivers/usb/misc/onboard_usb_dev.c | 2 ++
>  drivers/usb/misc/onboard_usb_dev.h | 6 ++++++
>  2 files changed, 8 insertions(+)
>
> diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboar=
d_usb_dev.c
> index c39b9c7de78d9..f8a993c058b68 100644
> --- a/drivers/usb/misc/onboard_usb_dev.c
> +++ b/drivers/usb/misc/onboard_usb_dev.c
> @@ -591,6 +591,7 @@ static struct platform_driver onboard_dev_driver =3D =
{
>  #define VENDOR_ID_TI           0x0451
>  #define VENDOR_ID_USBEST       0x0457
>  #define VENDOR_ID_VIA          0x2109
> +#define VENDOR_ID_XIAOMI_PAD   0x3206

Use VENDOR_ID_XIAOMI instead.

Regards,
Fei
