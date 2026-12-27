Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415195;
	b=4pVLvcRVzZ7NAiIxjsELpDFFAc1Nro5E4jOrHhQtFvP5MO/2NvEGa2RQ4LFdGkPcE5s7
	 cqMNNPgqeM5iVR4b/FS9v6TO3Kv9ajd9Jes0W1feAGWj3fMwqzGTDtmLnKneMe8D5jNr9
	 FGUTdcf4kf80WIvVSdiVzpX727R6EJjspEvlQ9kAColLoC9W5EmJg+QkTTHoJeKzFR9tq
	 l4d20SOpz5Fb6QUvOPhenzpOX/fiq3bA1KSItcgPcJI7BwcgAvzHfcI+12vAIzB1qvcOq
	 SAVc3++hXeubWBNpiAbDt6Ce2tJBXjU5h4aXu2jcA6E5iurcXsKq8Cc6sH/qz0xcaDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=VqClLihUBurzhdx+gfKURnUgWAYzaa+MZTc4ljrQsAbVpFMd7osM51DvjoO57nnVUQ9z
	 F8cWmuiYVtDAaWeyEExXWQSgGg8mLQCljhq9BdGPA3gME8Yr+OkyScMKLCuQzx/W6H+po
	 T+rcl+htHa+vsLhsNlKoBGWKRds9W4N/Y+DSyLtzHG04OBtdaP2Zgy0h3GIAI/OuKA+f9
	 c8JL3vIK1hrA89zqYAlE6YuHApP2JhNxBpw8BzBr8zaVoHikraHzBpDAYbKj/bKnYkb4d
	 V1LBaP2U7E/MoVzi3tnjgY8zR9CEiLuNbeg85seQ+HnmyEcw0hEnJInwqMbCGZKe3Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C790606A336
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 23:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C790606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso37665385e9.1
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 15:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415193; x=1799019993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=QRKBQsgtV05SpEMHnu4HkrLyPu2IcXv0XQ1hUIAOz2k8oEeVywvguTE48ExmrPGhhR
         7Np1cWP2h1sjltXfnRifOdjVgD5SPAmUTZA33j2jA1kcK8mOSJ2RliOO67UJO+7PPv9t
         zP3TW73Ic7faruOi+yJm6gXgg2VtwIhtiFWXvtjtMhMyqZpeudaKE+azbmzafdno3tub
         jkdkbAR9Jj780nhvO8KUCAz7G53xEy4LpPvMEGpJHny48xybTvSGLMSbR7wHnMvsFwde
         2qoNB65aRLSJdyCRmJ/17zW/0xLRb7Tl5KCOM/14syzsDZCDDk9ROuOizBfjj1rv+d5P
         khGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415193; x=1799019993;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=ooPXxnr+o/kRUKUkQHpscod+rdkBVxqZuDAFudPWGFC4FKD+LYDzYfcV6PCcfyvRed
         KSenwohGPcrD5PilLX7OrFt8lotmviVx9rDG7F72O/z3tkUWfCNIcFnTYqxE+r0YcStB
         DpxpaSKNxh0ORQD3omqV27HlF5IxO3ECmx4QgucsEqcpSRuCNOf5JTuwjRJk2rmC4VWK
         Mx3UfRUfyYmRzCj9tJWiZKF9k0a0+juzWogzxKu+5XKyswI2g2E1usU8peesrJtcTUL8
         ZSmJYkn7LHDXU+0r2dyzr2nsIoedSWfnSx6ivprpNsHESrwYfXpWyUZuyYUZkBzw/yn7
         BLGA==
X-Forwarded-Encrypted: i=1; AL+hErEgkrpfmz/Lw608hEmUBqq4DFdMbTW/IKIHjFSfZvuTcttBMxRCJ5EaiT5PScH77Os6BNLJwm2W6mU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw0MMUw8ch8jqVLRcoIHgbXdsbMSUeCFKcPmrgAluvdyiVsho7
	rmIzZp2Z8NZ/LaWP1/9ihmw4t/6ogiC2wR43HwXMvL7VrHtDaP3VOOsySDFOP3ON7iU=
X-Gm-Gg: AZFdTZfxsbM3TBebovNHkqjX9hLDX+1BA7mke61NNEAO35ubgdKiGQ+a6Pv2I9Fro32
	Jq9bhxKk+oiKeUtqtx17nt+4mZShr9T6dp6/aQCBtZ6jyj5Fr5qsx0C7RFLgmO0wUKAOfL1daOM
	42FRrDUbfvHNW8lwGDTwNTmUs/j1L9o1GUNAa948aPgsPFZYgxEG9ukQi88+stVM7CALGiabzss
	Vl11WrDOb3mIf4pGEAmawp6/hgXOR/qtPcLnucHi2GaE/eafQpHYQQRkdVLTUR16o/nlMu7FwqO
	CZcAIqmkaAGNZQ/VTlxxnFR5/Aps0FCmkWbTOBqdINHMFHsrig2+LaQLoWp7Radux8ABUFO7k7M
	FxUoZ5crucwdohpJvvtaNSJLmvjz+h/DoeySlYH/d2r8+m/n/ECMihsAR4wM17SqF2jROKI8WSo
	4amcgwyBLqIA3t9jiAj0RnGZpDEhs1ARTbuB4/9fLkRoWMMlj9cipQTsIekcMTA6qHvSotNtaeA
	FFLyVbMDixjDCvWRqyXLBbUVx6xQtVTO3lj7b2L34wntI1e+j4TLG5syd2JcNO0YK7hY/Wwchtc
	E4hn9HavVGDpghn6h2n1FCvYmN1ygw8jSlEefyHJWspl4VISkTI2R9/mTZWKhg==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr289497765e9.7.1798415192925;
        Sun, 27 Dec 2026 15:46:32 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm637774855e9.14.2026.12.27.15.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:46:31 -0800 (PST)
Message-ID: <74ba3a4b-f1e1-4695-a0f7-8897a70548e0@linaro.org>
Date: Sun, 27 Dec 2026 23:46:28 +0000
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
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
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
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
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
