Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=sA8DiHfmq2yrQ+Qm2Xm/0fRuuk8aBgU8ayBy5mYGM0mB3x9yoEgsHKFCVwfYhp6LiExR
	 t7bGi3npZ5/lCE7GnrM/xY87GPmaSZmk0+ynfPBH8lJR6xqAGSWvsxcYRcthjvdjv9arX
	 VK2SROBA6rTm1skHWIxhQR7fq2J6l87QkRH0GH+108O1eue8WdwV4iTRn3Zb7j0QFQUjN
	 Wq/eNIXt5uczFPgPepX42lFft+kGHsBY2jxjPtN0mrTaXEwJ3GcmcLj7KAMgXYdzhb1aK
	 gXY58o72n7k8zeJr1+zNlfGqMMtaY7cODVLchHUmfWt4ti3k2feNvDWYgLkCRnSh0jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=CH0gwVfcL7eqZ6SfAfNbB5NMTCMrUZN4MKdsOTGNBu/mtv7vTLLg95Mpq1l4jIH0CAcR
	 4Bz8rJzy5apYJJXZLvs8bun7/d411p0HlQR+0elZYFX+f2yKVmnUE5jVY7XrSGg+yn6lF
	 oeHk6wc6UipX59GLWhr/cR14/RUOJX7vfxCAT9vUF61UnwYlF2xE9HLPoAEiA2e605kVq
	 /nwqhcdR1xpSFu0cBTqKN/7BgI0M+qzU83KoGukRXuIvVxJ9Zsn+SlA+7lBHtHVLBwXez
	 iucJk35t/AgFUstPctDSZVATleA8z1OWF45hUBMxYiJslx/X3fyfCw9HDXq7ZXQOhTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD591606A686
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD591606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b922b10020so41740337b3.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=Sqwr8/Xl33fpR99ozn01xToSArzgTkWDDP9po1aKJQqtIRVtTow+rEkJpASkKufE3k
         SYzSdf1y6G4duQJ34XNDfXwx2cJdIxz/SaE6jA5ocrvMONGmfRBb32E2fdVFfTVFD8zS
         XajnkfPTVq9GiRv6fM7koSApijZC2F+Ar91DVGxST9YQj7clEGdN6cWi6Ad0wISIO3TG
         bV7S8TxMOH8+S+oX+V53B+bYb/PewJfB8IKnKvXu2LP5v1bknGqNk4HW5Ujsng4t8gFD
         coJtmiZ0oLJyutKuBpJPCnIaKD8PLZOsj1RsTxaaRl+eut5a6sYv4z3/DX3P2NzJZesg
         lhlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=hk5o62A0rxWiSDkEr6GtTR0A6HRkZBPT+wulSKo+iD0=;
        b=pLuIZirL1k2ysFyB9LKi8wd5pEmQvujQsc34Y38nyluv4XZFES5N+55c0ZqEWBLUOE
         VgwU9xNkRmXjJS1XFwwWygrIEe5zxQHEoMTfmjj7jjObmK4dYn708OCDZFrjs98CExXc
         lfQ0JC8m2PGlQWO099yRpIW/+AWh+5gJnkBnPP0u83NzuhCvbvmIvjT21xpNe773YuNf
         YiyPMAE+wudkW9ax30b+yASyD3fIDJXPfFTS4MAfhhZwmF3QgKAPDlRMRzYPVW9A3oQE
         lt3qC78rSYEJVg1a9S2nc5Ya9pmIDX65EWq4DP8BUBxE/WGF2//3sLM2xx8Hnapz3F63
         w3qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RLppBd3++Kk6S/uoWFMNw0WnSWqNVGdebhN12IyTQ2ElSCH12Zom+/DFJ0e7+SVfJb
         ZIZImFVWX3WpXqEEe3YZzark0rZGy+ykrVbsXs9ZQt0fjeP/kQz4SeSvyG9PXl7kxqAT
         agZKtUBfPcn4AeC8gdIff1Vv0ig9R9OmGYQF2wRI7MlLE978uHI+DA+iHLLOhlYTUqh8
         oJtZvipV/Na/lZkGiqiAPQCztbbuBdRJHkrEYLA4WbVD9qkXDvXFUQizOtLSfa/AY31W
         khUzJ29ZQz9Nxrtx+1UcNig07EvG2Ql3KV2qFuXkoKKV8UQX4/Xn17yhqbl/S84C/wfN
         RezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=uwHSe0tvN+V5Qahu8InN7E+PbaH5+AYEDH2PwhEv2OLoI+xBFUY+QF5Doygvu28gq0
         CwLhMH86kGuLVRcK6Tla2N5tjuRkKG5GqJYtf2pbRlBd/4O/dPIFncotEafSa16Vugn0
         7qU+mI9kvC2ROqJ1aRl/jPYswyT8S1dXiwzULbcpLfKeO4VeNlolQkNBrFM0XdlsDX3D
         ugiup7nVjRewnlvbzXKnGY9iLMQe5P/yvQzadFJ3v3nMRb2rplHuyUwuLRVMcNnorjcF
         KVcAuCXWQemltMOl1Lr7ov5CVlpLMn9uPGOgOwm7Hy03FEVlghA1IUW9rRnHXgCvQo9z
         DSxg==
X-Forwarded-Encrypted: i=1; AL+hErE8eBH/N6WAPoQR3MX3wmjUUk5Hz9msGS6IHHa5wRrEQ/wMS/WpWA71eJYWVVJ+tN4ni19GzeWaaj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEF9TqMR+n7nbQp2KT6H/EEH1+kLzuB+g5kZSkXSBgiWXnA8Jg2
	IB9R7OZrxXL4bovCYx7tZOPhEJM9u1Z1prmGN88pC4JFWStO5/U+as2sVnp1fGUHVdDiou5WBcv
	NVZBGg5Iyp8GrkuL8jpFDk4DOnYdjxJk=
X-Gm-Gg: AZFdTZd/VGFu0I0kVPrmOMxbH9frTCAqEErTDZGpngqTSCzIlrq0UNKQKypejemC15i
	9sczcbzCUeSIOqsvZFxJQ+A1BhuYld1F/LbCnYzwIRiUKb9Z0hbL6UqA4e/NTXph4xL6KghYhQz
	UqjSo/j2wJyzZpvCa/BwedjeCaATa5uOhNVWf6V1YjpuHNSUO+2fl7yEY2TdZ59bUILmMJjclHO
	AXrymWx88l6fOVx52lB3Wf9MORcoyNeG22kAZ6iNfKiO32WpXy2dUVyLTb8/OySXAUKfQd0tzx4
	pgk5udgWPKpm7zUXJouyohhRo1IiMffl29xqYgieBKVCaAvpX9uvUzS/G9t5YtGytORkYuAzQMu
	SidrtTQK2U5a4thI9aBrSZACHFTBRNul6Y/C0xzSIBGAtS54VJmeGaCw8NxjOaZV1tUiFlshkfo
	x58cyYzdf8ieRKWKRGuu7Do6nncx7lxPdrrXTeJlFDGLYWioMzLf0TiJIKokLqlmMdtbBg5tXso
	eeNd6RoUtBSUCO4BWoXszpX55IqdsglJzKMK1kQHuHgMPgP8dqbfQ154TBks4ocnNtpxzionXbD
	NUq4pADNd9PqEuKtMxJrEAznWCWx+juWbjYjIlk=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
