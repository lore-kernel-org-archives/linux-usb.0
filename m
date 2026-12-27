Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415155;
	b=biA/CnKynTGCzFhXynoVyLnzrWzla2scGpWqtJhOfo6FDBBsvQ8nvR45oovLQMBpL9uN
	 8g3fD0Fsd2RWqii59csQMQcs5GaEknGaUzDHFjWjTW4AArW1TEPceKCkj3pjRU03z44o+
	 1lB5V6WJc/U6T2N0kn5zTHcwy5NbsujMk+xRsGoMPUAtd/xg0zU5JHrBbeBR8IC/S2jc0
	 fmr8+dc6frp8w8FERhnpM3FrJgH1jqmkLFZmAcrukNS5CxSSbYpk4QLJIGgWgxhKpO0yH
	 59LCU066O+kjFhe8/6qALk7oVTj2BXomwXfCwkK7amNFl+NL8JQK52JdolY5+w9DmPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=NalAyPVTWcWv2U6gIjvKn6Q1yCLY6VWvmrUweNYPUBO4RXRobE9IXUMZevqnUw+z5KDi
	 s8LvXOoj4KMsqKxl6rwczyAjCM8x6aCos13uwgYhgn8uqHgZYjWVk7Fk+OH7QzuPgQnTn
	 u+3+zsDjiI9N9JLRPmEbaLWtf6iJEIfvtSNIgbDf8vIxS5vgb5j8HKSDfLVOmC4+EfWOc
	 WAV72zHD+JXyE1kdGWCqaNhhfblPvTNpRZr2qZOGRujtb0j+pIo771SVPNLE3Ky9zZhO/
	 kYj+WYoGcX+3ALd3AXS7/brRXTJXp9nqrSR0NSTqY9OLSrWN62HMmFnnQ66nhTVcMvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6D7606A331
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6D7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso1245765f8f.3
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=hWq3vKPGaY4FCSR1Ls+7zTe7m1SHMCb4qKomSk9YypgVhU4K8L5WoCrDaFeZ8ZE646
         ybuEu9Cc3icxKqwojvOp7XkKSx2+jourEqt4e7dPydRHTOqvLUbxKy06UwAhv3mjUUdh
         JdvZhBYnssda6JfwNFDYENiVAkhGs95TtNML3bwLaoQ2R1vQRxHe+bBaNFdSXjM3/7Og
         GEzdK6cYu3TIhq2o8aXO5FY0yWmwILl+YFxoNHfCpsFyRu9DZ3oeJSLEaTU1KclcfC5K
         lwW7EsFnQQr4uASQ5GYqoQFwMqv1v/rK3J+vm2Ltfk1Dv0sy5JQ7+zzM3X0DtMGlKo+N
         F1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=SVcz2bAZj9qs99dEZsV3+JzWifyJFruj+gN15X1EOdB24Zq2pHTCxpFgHz+nMcIs2A
         qmnOq8VcY36y3v1O2vN2EDpjTAhKlyAF6nsyY3y6McLcTTqvCYxZPxP2u6CmfDptQ5o7
         +a1frwphsCYXV9Hk2xPb569g61gGbfFtqn7x0T9IyI0Qk98hjrcPn+6pN/9w8v7L9HTH
         wo43ymUT4ouWnIhpA4RP+O9G/tIh+74oXcvgKLc1hpq1Zb0I5zqSRpx0ZpEZvOPeA/Ur
         9SQupahm+vIrhvwn4DkoWvetwvo2FARI0KATt2dBPkEFmkgKCnTUR8Z6f2QFEZu2dKT+
         3mHw==
X-Forwarded-Encrypted: i=1; AL+hErFn1IXFTn8Bs+mEnEIY2QDbmGOSQ36ESadhrQCezQddwlx6+wNtA9pipPO1MY/iBgkFuftTZ8LoecM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8hEfMRcyljTXkpx3eomwirAleNPCmHNIho8Bguak24beE/Cr5
	yGZ+hOqnhhi2aSB2KwL5KIgyUrqf0LolT78ZFXcqRkivnbi+JJ4Meey/u6U+APLhGVo=
X-Gm-Gg: AZFdTZf1Lh0c3TnpoCNWE+0h2vyoBIt4aBZw6eabpvz4wKjuac6EzZXeKfhNA3F5C2J
	JWG1hrzF3VjYL4CD0QIRi+2az8WMLDwyc/m/ycQ4TsoTXzZaER8yQS3Qzs+uEmmnCVFu87gfMCH
	LtKMDoO7z7UotMRZjigM7IYW66NOvFHTW4Mz8gOU1IzXOTTuXbnzq75Y5A3kUkxnqrGzY7B81UN
	r2Z9x0+tYRFzg4jc+NH6ib0I9mVDCOrrY/IGoAwiqFOPhNOec8TmASleLybHy9Jr31J6HVqFw/S
	kXKEuo+FE37sMVSWQCV14ooiCz8CRnbJ10liOhdwdelHj5+8SOsSFGJW55fGYsOoFtJnZtzXT2d
	t1H8pYEA5IaJuQBjV6L1jKQOTuBIVY3wr1iz78enpc7Lewq6sXRoTKtAnabNMPzBPY9bEwJaSb4
	e9HQ6jAU704/XB4m30Q8wi+2ddgTSytUvo6GnX1AkyiKenwxsFzqwrgZ5BiwtCz40wbOvLCspaX
	VPSmGZOisi25JZ3AgTGPsAsSvW+GZqbzp/a0Vf6SkXTyVtZ96M3N4dEKQ9VRdV0Wy/OqTElIBMc
	KCM5qZzFCHALWRigALD5FrNLbxIVlUaywzFV01VUePTpXRYtCzuRC+S96QnFXg==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
