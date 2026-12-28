Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=HuL2Up+mEsDD6k9jfWb8gdTic9MSnpG9u6LFWKlmfHpMIZV6F2M5h/5y5RXiuJudPa6p
	 xYEBLK4UHsaEHzQbUACnjzFBnsYx6ezZJ9TEqmTDhpDvgjT5KNbWl0FwVFCf1J5ESQAA8
	 uEffp/fXMwxqbDpFWFW7xSEsEMB8o24QBWc7iWIgREunCa1nDajQ53nAGQA1nKx9lAptJ
	 IfyarDVa3N64kb1L1ltYB493z43BCldXCqEVtFBJvNeYcJeYo/sbZTyBOKJezSBxMYtZw
	 G4jB8WhMFXV5f2VUdtZSbwV5BoFh6pDxaOpYIiQbl5LntckpM7DM6bW3faNUfqfTINQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=RqYYvYOyo+B5iwvO2FcaFqFFt8Tf8BsBLukduj4w00lhWWR8Duk6OLWnhKvrrlbnT+Ry
	 Iun2IixxjwuoC6xNnc5rtfYWvRmEn9EkZBd8JsxMDCWMgDJW347+dxuICMW5R0JJxito0
	 bFpnRULQJRj4qwuj2H5S9EFVi+202CLMKwvC1Gy/aKcW4e2nT+8bokUwy/nLVUC+LjTxP
	 bqOb7awAmPQE1lGToMAscBc0hlgdRjQrC3Rd9A7ppv5ClnO0Hg3CQvdTGw1uKxpM9YwxP
	 I4Blz+r5Q71itNufj5eAtqNYGLclnJ4WrUdokOipJuu4z5lhVF+KghelNAHHEUmOo1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00B5606A684
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00B5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-68215b119ddso3897097d50.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=IusHaiuO1llI1vsmX13Yj7b4waU0YKocRBSaPbF50SgmWiFyXkp26FPHbpWa75OI1L
         LvDWYBiXPnbrY3gdVXmWFmIdiybUfEs7kfpHXtXDN94vYdEPU1yQMyouLGjh9osr5W6Q
         Q08f9X3WXQYo9eAFQyJ8a9irzce6+dfbUi+CrbQR88bqh2mBFR9Fzcns0S+70MAhyb3f
         UR7z4/13gQr7EA+d8tCXcuNMCNUw0jrO0XP4Q0YLDmxHCkpFeTSb5tHVac1PMky7V+N3
         2sBQ/Oz1l7cEQQ+38LA/EZUxQnYojOfp1ENV6IB5jF0VsAS5t+41RVHjiaNodjJ+j4/Q
         tnbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=K21M3YqNatzgS8UNJHkZB5qTwzzxsFtBJUPvnAiYbJs=;
        b=FvNHu2OGvB0vCqg5LBtsOxurDeRPQU7S6dC3LqX9ni1d7PR61fazcsIcn2cItoPwRu
         jc7/iU+4p+OSqreFgJtSecLv11sT5Ow0KF0fBrAAB8RK3pJa9pJmeKw7+EixrFEL3NGF
         ICQwmGMYN2cOGpUTk/Ke6rtn0HdJJvRlHZbMz4ATZRERmTVLx2KalS6wCfGNLsslSmxw
         L+cO+AlqRXrOXhv9Rt7az52/cG44iWoU3If6v90WFz3Mn63b/plgWMygSQlLFcKxeNv7
         bp9UbBvrEUebMggGyr7JdYG4gIfWBdWQKujSpWKdIjeaxshDqMVIfOx98F/7utFbhDN3
         2Mkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=TKARfW4+iXvh2pR/38q7SFDrwNykuoTU4P7XAlrhT+GfaPuvjEQJqtm40D3KERZ6de
         sClwEe8CE3E/b1xZXjHtXhXzRaB5VgBKUM2xu7Sz7GbpA2S5/P+pdwRRme4AGejBvn+1
         6gfLEA3CMfBXY31sVigg5K0WliPJcIqxhD7DLttR1oFpnhEU4VJ7DpyuMPhXcM4gaxnC
         pjcupk8O7/xmjSYmfkBEvfCChN0o6aR8elP0E9fWtSzCVrW/R8udXV1lN3OCPjCvajfk
         6Bz/s4Dw8wyB2oGsgEbkSDW8D71ilhevQ3b1pFnMDTzdNXTK5fTdWuNIh2VZU7qpcP9r
         9hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=frOEVTeSTsLbHSkMNRJ/+GYT2zKo+5K3bwj67X1uQNgYUHEhVyBnSmGjPAAqEJ+hiw
         ut4upWrcHCkpQrfIX4roE2eZtyGfJsCGhl+0SqHB8uFqobdEytx0b4/+dItJ6EywiDrR
         zyaNHXeXfC/0zvCP6QsntYlWd2Tk1RWefK0pJ4uxb79HLRiuBZyRx43nfQhFJZBPBTRK
         ntztsxQlL27b/Zt51PuhW+8WbnBHGwZc1owVd+WBfO5ncy1yL4vaZEwI4SCjQmyarivF
         ZfjnyuzQaQsPD/h0UXPBlbQSwnoE4ixqVLBY6VpDKTyPqbnbfs5L84Ug89kEssKJmeF9
         o5lw==
X-Forwarded-Encrypted: i=1; AL+hErGAHl10gZMi9F1sPdIjDQK4RCxLs+0VOOWJjx9BbrO8kEAkLIZrX/wjSxULg6+1PmZF4yQwmWxB3Po=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJn1fSHyMYRECLSCA8auQ0fWNNSdYq4TX15+dUchkjotafFcLQ
	YthnRnfj3x8fmEh0oxjAc8l+yuc7xKMNll4a3rUjT6DounPc+oHAFhgVgm9aoorWREZBd4J20Jf
	xPH0UtNUks8h3h+WoYv5dAw1ooqOIQkI=
X-Gm-Gg: AZFdTZd/lD8ENR7CVEuvyBmYv7auOT388rZQfpc0guxASdWEOWLcunOqPqoTUapad7H
	TtJd1cqnBd5XZwO3J7+V/TDsEu9IB8Qqq6yJvqwL8B7OjSwsZ4wlaehCb6PBWPgJyIIpoydvOJH
	kKUe10YHZ7PZH4ZCuz/qLBF4EjcJI9qHtS+FULaKywFluUdyynNtdsTNL24fAt/lv1QQBk4xGbz
	kJGfvoVXD5jreNvjm9usXnDTNQ9HUSlcB3WTKjFGtS/8LNfCFSOGtyRPBzmkHRP64S5/Lw8kV2Y
	oGmviiS2biHQjvTzIi4doaO+JIXdkoiiZ2WS/LasHGjON5V5Nis7HKciI9AIN/2FuxC6aqBS4Ac
	pul49odslBVz+U+MDZvx4AWYTo76p2/0zXbExDKUPNhr5E6vjWLVJx2VN2E9kPn7nOUir6N5nf5
	hCIOqdJKMUxwpTWZt9EVP2ofmc07Hnrhby0V/6/l6ImUalOC6v5t+xtQzDDANaUMtIaiS/7aXr8
	zhsTLHeSav4ATnzRaVofwWX62h/oKqDHEaIs0g4Pm7G9zr6+mCBG5eNM1dmrgyTS4S3BvAB//5x
	ccP/ZXPGsntV+/qhog==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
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
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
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

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
