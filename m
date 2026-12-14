Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252218;
	b=tAJk0wXg41DGpvdCIqDsXDrFeYQ1v9fsJDbFie18dQ0GHpj1vXaymfV3bU5VidFJiYeF
	 jeGjnrTZP2VszY+YIwAAYOWej/cgmAYcdOqJhCZBNyids/v76L3PiwJl39VRbYx51hnPn
	 +o7JIzYdzakJ1Yopiw4kYap+8CZnBimugM/8Z3tfG4HqxJQ5CvsiScCszSjk00SR4TpVX
	 FwPu9XqCtKDVQiY6LfMnJQnYoo0M5xgDxOGJr+vQp/i6YQoR9T3Lds4xcqt4FGTvWCS+/
	 v6OlG0M8cuEJFah74T+JVNwnRP237M8sKFo7e59nkNHDMJouv4hv2Elr1LMVsXrqgcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=WsA/PGXRvy6KVShQVFS9G5s932Ae5V2q201HkOXn/4g=;
	b=5TNQcihGOcSrXP6+hlo9YSnUV7ymSkBDjEfq7hikUpnGiD6Fh8jR/zgjAdP1iSDT03Jx
	 cyaLtNYpezVffDxn+PxGbTXrmab0Md3iwyIUeeZzSJsZkUpudvGZNZQmx9X1AlyB2XQoI
	 +FezR1J1r+uSD93fAsQ1K0fL5q9SzhukI2mJ82KT7AqtcRi9qLKjMVIvh0QKU6AMHxgR/
	 hFQRWWm58JqmuHuMQUsje5r3bChEGTsYzQXh4a+Dob3jaWjI5baU/YI0FK+FcJOxpIl6q
	 wToZqMntZZbxaBpp0gVEDO3FYTX/Ihkq9wV4uUr//qTnc31pxRkndviCpO6UqDTFDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rf//mNkY";
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C125606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 12:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C125606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf//mNkY
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-53644b28706so48149931cf.3
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 04:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252217; x=1797857017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WsA/PGXRvy6KVShQVFS9G5s932Ae5V2q201HkOXn/4g=;
        b=rf//mNkYuPH+TuiTdHYP5KP0aC8M5t0lZqiYNuezZbX/n2HdTFyWC4SBuqjB1EgZfA
         wAzUe7hPOCeHrtwjGUbpbJxRtJG0LWRtsRRWULmYfxdG2mP2F4KUjB7WwJ+mmBJgXmib
         Bq7BXPJyA3jeAxV0n8k95mGLfhUlmp/l6YdzrWue4ScdB/5eDp3O9/Qn4kFIjnvENGUV
         GN+AMhbt06Ig5paQRgvnbFeDuM/d1b3xJRhOOD+jzTZAcTnrXQl8WtwBT6BcQe5knNQ9
         SgP4d50eOhDYNQzsM+CoRCclwJvpZPrLxnjB0dF4rkVA/xLd3HjDIglnrLPRvtHcCBea
         /Kvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252217; x=1797857017;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WsA/PGXRvy6KVShQVFS9G5s932Ae5V2q201HkOXn/4g=;
        b=a9MFzMuoU9iXUBsoKEqAsa89QYVJvpBXy74Iui2OSobI/9ZM2sHbTmbXCZprzL6dJJ
         UsrIllV1N4zVkJyQfo98cmlg0j3qkd4yCsKVKqbpHFfSH4z9blU2//BHU2JUzM6kdeVd
         Ox4dSo/WBFUCEs44Tv9POcq0Of3FYuEDJg77bhR0LKg9Yi/N2KUIM6tivApmkK7QE3z5
         cJQ+rMrqqcfg9sYue3PITkT6ILbnly4bSigIA7tlqIePaLZqkuSWadQWpFGP62+mqfMp
         6JnIscDNm9nnqibyyyKtMGM/YAExFRgKoN2sCS8x2V08+ieCH+3x2E/ERpXiSar/4K0Y
         zEvg==
X-Forwarded-Encrypted: i=1; AL+hErGIXEs3i3jlp/qcYOerynUB+RM88hTqRjt06Ax2xaMrEOGjyhHQRWmGPSBrPX8ylKRG7xC7d1S9yYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xkKNlo767iqtMMZLajdZcKwQL9yjcldGTj3XeP0q98xIw8+hH
	dzAmqMI5J2G8QkL1HsvaeJLTLrJ1lOoyVoBzijrlmToy88LzD9Rr36Ds
X-Gm-Gg: AZFdTZenpT0o6nYGuB5H1X1rbtZg54NdIWacKtyeZWOAuz6oe/5VUvyjakchf2cOed3
	8O9ZFS/v4FwcW4hQ77BNLgFbXtn0zq69QONJZmViAUOVh6WuMvC5T3ZthCtb8jo/CxGemNV/kvR
	Occ+VE/SaqBhnygdao54OX8CGPvYFzN6WLszWsX2rOUIPYlFhBpmZy6Tz3m+XLG+mVAIGQsaT6U
	8lcuB0DDMdojomghBmBzpR5xY3YXiQXiKBA4W2Ykz+jCTnSOiJStHQxWJE78lTaTCnMNdMWSvpC
	fVAbk1eSXvbSaJVY9T38sePr5YAN8SnfC6f+Vi+fosk/OGoomyQg+cNW6gMnWhvGUWXcBKrObxJ
	B0ty58+A0pfmO0BHYBjEWIDukhsMmr+iKgBMYUT3A6JSNzxsnkAgv+hukFo1LVNxgBebINsI44l
	Rk+wcj4mtiI2iA5cpyfTyW6HQK1T1+YDQ03lAS+8joyn81jyB0hjrLlkaRVe46dDtTXEeHNW16Q
	3S/U8zwEhyLiRJ9+XT2JHwfhoRQty60KKFrnqdMmMJBbR+2o9Hm4uUfqoR2yfz5Goj3IhljTZZu
	FBdvTh1sKohY6XBf/4gPWGn4PbeQTzqlDP5I0zxLR8l9B0/0eIuPGVmaOAQDHQIU7ubQmJ5iVmg
	LsvqN3w==
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr37350981cf.74.1797252216867;
        Mon, 14 Dec 2026 04:43:36 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e1857sm41579151cf.1.2026.12.14.04.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:43:36 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: alastair@d-silva.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/8] arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 2.0 host
Date: Mon, 14 Dec 2026 07:43:34 -0500
Message-ID: <20261214-0315Z-a733-usb-v3-7-review@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013127.3204917-8-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org> <20261213013127.3204917-8-alastair@d-silva.org>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, 13 Dec 2026 12:31:26 +1100, Alastair D'Silva wrote:
> Add the USB1 VBUS regulator (PM5) and enable usbphy, ehci1, and ohci1 on
> the Radxa Cubie A7S.

On the Cubie A7S v1.10 schematic, U10 (SGM2576YN5G/TR, sheet 13)
switches VCC5V0_SYS to VCC5V0_USB20 for the J8 USB socket. Its
active-high EN has a 100 kOhm pull-down at R65.

USB_HOST_EN comes from PM5 (U1B ball N36, sheet 7), which matches
<&r_pio 1 5>. The existing vcc-pm-supply = <&reg_aldo1> matches RA13
tying ball 1P22 to the 3.3 V VCC-PL rail.

I built arm64 defconfig Image and DTBs with your posted v3 and its
prerequisites on next-20261209
(15908e5a31434d8e401f705a065ad534c8a6b22a). dt_binding_check passed
for both host schemas and the updated sun50i-a64 USB PHY schema.

I also ran W=2 CHECK_DTBS=y on Cubie A7A, A7S, A7Z and OrangePi 4
Pro. The pinctrl interrupt-count and UART compatible schema diagnostics
were present before USB v3. Patch 7/8 adds this DTC warning on A7S:

  Warning (property_name_chars_strict): /soc@0/phy@4100400:usb1_vbus-supply:
  Character '_' not recommended in property name

Patches 6/8 and 5/8 add the same warning on A7A and OrangePi 4 Pro.
The PHY binding and driver already use this spelling. A separate
schema-only run with IRQ-bank v5 2/3 [1] and UART binding v3 [2]
cleared the baseline schema diagnostics and left the three DTC warnings.

I did not boot or hardware-test this on Cubie A7S.
Nothing to change in 7/8 from the A7S side.

[1] https://lore.kernel.org/r/20261210152926.355111-3-pmazzini@gmail.com
[2] https://lore.kernel.org/r/20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com

Enzo
