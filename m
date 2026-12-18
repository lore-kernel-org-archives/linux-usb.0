Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591562;
	b=sIXSIX8gmP8mkmZbKfzWEbpa7yuSxv+dffU/LLgo9NsCl+eJKCeapD9ztsAJG/q1pQT7
	 DnB4r19a5WzaWxcZN2oMJuNCMP5MM1m3MfXL4Du7bt8YDSb+J1rQfSAlCWH9BXaB0nl1+
	 t+ozpzGQrBs3HZQJh4wtVC2xQOp+gNxxzinuW3P1cTqctF9oOCHa/8SZg6gxuGc203gmB
	 OnUwm/ChxR7evnwbosNBqR4SohUyClMm4OgzPR70sQ5tzg9qLXVlfnRpWrofzQl8klJzU
	 hjeLputqcaeczmXrwFq3iycWyhxXkGXw2+m3EJeSnvkcY21PPCJcE/+nkKcstM0+1jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2c7O5Oc/BAiM14ga2+nauVrWoJf/eUmYA9oAwXaMnXA=;
	b=krHNWSw5q4a8qaSo/rxDv1htl+DNNCg8RNvzk95JZ3P9+3UaJSnNp3rRuSC9RjTvaGBG
	 wlQJiS17Lz1VIcWAYmo2u/8n5QsCZMMnMPmTCCe9F/McepHbMhV23Rf/1uQC2uLGqel14
	 SbNZE15mmuobSAkh2fPP7b+pgPHDvxhAi/J8GlaHCfFVLyQCK6HHdiDl3XLPWBYQcEQXm
	 MzeXmbyE/LDvc58FP08Lt88Ag/YvwQ+v/1PLEXqFf/r18Orai/eSpW0Q7grNP1nVLwaGJ
	 yY6yJVwGsFqG5rcd2yUoyHWDhjeOsNSPguxee2x3Slxa5bgP74sbXtCu3XmjTP2cTQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jKgJ8yFI;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BA0606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0BA0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jKgJ8yFI
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so17190385e9.1
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 02:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797591560; x=1798196360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2c7O5Oc/BAiM14ga2+nauVrWoJf/eUmYA9oAwXaMnXA=;
        b=jKgJ8yFIOWIE1pc3vWBRvvNAm6sPKf8qQRCGfymY6XwQYilh7hex5Jhd1Gt3ScXvt5
         ggA6imB3lIlwZ6YigULpFLAl1/RT2SIYzmsZN9yHQ6G7EoKh/S7Tb7hgCVhjG+UiIqdw
         JdHiA6eLitHIPLds/gOSQn63aZ2W4UT72u1iJSur6xUMoC60Nx4B4vF2F3Jk6KoDt62U
         ELdAKi/2XvJXZovaoc+tnVDolJuWYxOBmvXEkK9JYZCjCy4SSFc4bRS/oKo7e1Xt8i1O
         snBL24SyHAhCwucg/h3GLXMecv6XP/TiWVuDGKWk0wa13z3XZgnU21FQUqO/plm0FNa5
         eRgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591560; x=1798196360;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2c7O5Oc/BAiM14ga2+nauVrWoJf/eUmYA9oAwXaMnXA=;
        b=qdzn0kVpEI1RUBkyPUx9zfi4LZ5gyyICtIjqQeFKOZdrUkBEdlHA+0JXY4QXIgCaKd
         vpH9dIqBM+JoSlHd1NwJXTP3RtHAb6jQhjwzGRDem0/Hp/Ybmt+jqXtx077Z0/tRVwZZ
         awZQzgYEcFrwYxWvC4xTZBSKlIXG7xAOGW/bezLeigZAeJKiEwiTf+xJ3+btI3pnyjQP
         BrWh9g8c7MCuW6IUjO8SJA2+1Z+6kHr+mx0dUi9vhSkqnw0DetnZRpCskNXSIYeRSWTL
         9uqrUQ3zteS4WmFo5DkjLqqnyuV6WcxGNBbXUHEoEt+bosS9pyvRLtic5Lk07hVy2TSs
         dfkA==
X-Forwarded-Encrypted: i=1; AL+hErHAuvi5gFfrvKK6vKZxp2OP/ieKNF5KVzmIN0eufd/rLMCdyFekRYdz6ArtGLD3nNt8tKUA0Paj/Yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2RyFFOFOxSZYcqc3RB+xfW1ZsH2xJnsw4sF4dZLGqCNoeEIO8
	CHkKe/yqWPSFeUexDpXvsDIp5FETR7qDial8TD++t4HbhzJCkjgKbnWiX4K1VH6lhDo=
X-Gm-Gg: AZFdTZfs7gi1RyV2c5FsB/c75UGbkZwL17RqMv+HCErecwny+dgomPx8M8gDalvhSxR
	UwNbbpY12ukhyOjFnDtGJEAACVAwtN0tbWwxlWAmA/wa1M2cMe34VRw1YlgV+GY/SoG722v9oqc
	ubodSW0v0h7+eY/T2oldsfcZoHnHztmegcRC3VOl9hZBjUAMgqUQmXLbhxMleBBEh0Bxa7wWXYk
	twoMr54nYBeg8d8wMt+DM2NohDnmQmQTF2Yyu7YsGslCTWxbA2Wlx8aREcGU1NPr8XB9T3nHIDG
	DVgJTE12Bupur0AW4q7/x0nsWKZ5HTtcWGV6hhFhHarZEdbP63+db5aJI7oSAaU2Kv7RiJY9bQE
	pGkq0/gScX8SDVHk3R3qrIaGlfBvrzpIMKUk0T4oIBNvrI0oIR0/U9xLJXn929ArXapniKq5Dwt
	bcOAjAYCwwy5TourMkL10D3gUvPpLQnIJ8fvIDHvv2tM4XN5dvRlfQv5mdx+DETm8zbnJQHsk81
	BtXFGAps5L4cHwdLVP/X/kyyspEccAUCugPJ76wE0VF/NuRXyrIjjwFFpM1qQCrktxtCb6W2cAk
	Ivz2qsGtla232+zlaUgmTetVxLPi9KAU+vGeZRHQ/0pptOjwxehZyrqqQ6zYZA==
X-Received: by 2002:a05:600d:82e5:b0:4bd:9759:e0d with SMTP id 5b1f17b1804b1-4bd9e0baff6mr85187195e9.16.1797591560165;
        Fri, 18 Dec 2026 02:59:20 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd95e5dfbesm163925505e9.8.2026.12.18.02.59.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:59:19 -0800 (PST)
Message-ID: <3cefe543-a9f6-4d4a-ba50-dd2ae1cd5c32@linaro.org>
Date: Fri, 18 Dec 2026 10:59:18 +0000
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
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in
 get_cc()
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
 <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org>
 <179757083785.32226.793999971765487776@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <179757083785.32226.793999971765487776@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 05:13, Vladislav Poplavskiy wrote:
>> Does the unpatched driver show
>>
>> "unexpected snk status 00"
> 
> Yes. I unplugged the charger from the hub three times and saw the
> warning each time on my Xiaomi Pad 6. I used the 7.3.8 driver with
> only IRQ logging added.
> 
> I removed debouncing_cc and the delayed work as you suggested.
> With that change on top of v2 and my Hard Reset and wakeup series,
> the tablet powered the hub both times I unplugged the charger.

Don't you rely on the delayed work in that series ?

https://lore.kernel.org/linux-usb/20261217064441.54496-5-vladislav.poplavskiy2004@gmail.com/

> Thanks, the register dump helped narrow this down. I got the same
> readings on all three attempts with the stock driver.
> 
>    debouncing_cc=0 SNK_STATUS=00 SRC_STATUS=00 STATE_MACHINE_STATUS=01
>    SM_STATUS=19 MISC_STATUS=83 LEGACY_CABLE_STATUS=04
> 
> TYPEC_DEBOUNCE_DONE was clear each time, but get_cc() still read
> SNK_STATUS as zero and reported default Rp. On the failed attempt
> the last "Debounce cc complete" was 8.8 seconds earlier.
> 
> The first two times TCPM saw Rp in SNK_READY, then handled VBUS loss and
> resumed toggling. The third time it handled VBUS loss first and saw
> Rp in SNK_UNATTACHED. By the time Rd appeared 319 ms later, TCPM
> was stuck in SNK_DEBOUNCED waiting for VBUS.
> 
>> Do you have a protocol analyser ?
> 
> No, just the register dumps and the TCPM log.

=
