Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948633;
	b=C6tAQUQRqptQ1W6MRMAgLNnFktftdyxDR3QtYfdIlyvOZUFhxObPEGLqP9iVAEykOPkh
	 5iXqSImzgm4xCSgTwGxeh24MYCF/yldgzsTm0i7rjvXbEmI7HhPlfH9cA4SBDN3y8m6ef
	 me0+eCWVl93j68o1pX+a4rhuDcBr7gllh9mn4pLYZhYH8vyoYlFG6N1/EPk8pQgnH32Dq
	 KADmBk7D8BT82HDKk0Xk1W72pHI12XKSf2CvlKI1+s0WJPy5XX2T3vyvGNLgq+PcUgv0J
	 3mK3EVCbD6qMfVYAIqMvZ2HjMSPoE4wTqzgNp6eWUAnzjaWoEWWDXu2YEiXt+tdT8fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=70o3zHYf4fE3JGDxbJ9MBLw3mRsMrHJFDBkB9hIMBmU=;
	b=ByHKAc+hoCIDfwVJWb9/9OdM6m0Ji5iqVUZT30o1/DDy0n7GOtkDaTJ3KekjFH7i1mEc
	 eFUVIDOmWxash+0eWoX1m/5RZ+2S7jE8PDEdZCFFVVj/OWB83ocEIJGEHM5HHeVbYytJM
	 O8jTM64NVBmi0GtH3qPLCP5yQULsYHZaQUYlfXAgJAE+vMYu/oZRVq+5a6qDeD7VoQtIl
	 rApQZ/s2xQKSNsgn0cFEX8EkkzB0PCVJwhoUWS7iAurCgfsJXZR1226KAf1wSrR5IuvR3
	 /ETspWRu6WxqXNEBeOE/pTuYlvGZ0MVNfpd68MqdReDXzdkC9Wnn1jGIG18SOqar+CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tHN1uu/A";
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5071606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 00:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5071606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHN1uu/A
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b008db1662so1646411fa.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 16:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796948631; x=1797553431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=70o3zHYf4fE3JGDxbJ9MBLw3mRsMrHJFDBkB9hIMBmU=;
        b=tHN1uu/AVjVtySHvC6LrAVXjQO6/aPQ0zFpg3zjGVPK4tITkpR8jgwfj5GtRdfPRX0
         ulMAVH1Uh2P0zEn25xWlYLC5urDFWmmxYTXIR/qPSo4LWTaYfdDQ6gp2tqMNp0tCK2mr
         cPQw2Yj8UgcjJL8dxN6dcP9YS1ArHK2qSBMoB6tXRA5TyqB5y9MpPEk1Ox0Uu2fn5bz7
         BD6SG7pjn9vuqct/bdpdUxc0iutUkB1H1KfwuhFdvwJVcE27khcFtV/g0fM2c2bGGKHJ
         gSPbJ80a3x239NLvwg0U8yBIUjJlKZ0f+MOPLXxRmbChKO9ePeLhoWa9zupmwoSAatFt
         L10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948631; x=1797553431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=70o3zHYf4fE3JGDxbJ9MBLw3mRsMrHJFDBkB9hIMBmU=;
        b=V7pYzpstI20Oyyzb9dg9lTyDO1mSqvuIlLQAZBth7HBxXDg+9Egd7dBlbkBZt8kmaU
         B76WG3BWSmqh6wMC1f8TMZOR0tNWQdPZeafjjIXzUlMGDYJoLe/djivR32h5wdE1Z01I
         VpXc0uLq675LttMfsPAx1i1pw1CG97wxVe/NYX+DkJwEWE/66t4tsjPGAncM/w/m3T0/
         CjoAJR5FgOaAAhIdzzoogCpfgQ7hNvfB7LzfGLY7LOFew5AqwfDA9A5si1sGOudGVPKm
         3ugGsXTUkXFcpS7PO4/y2aY19tAVdZ133Jans5J1XGuAuSFQR6bqQaCHKEmMUchMxRH6
         mnAA==
X-Forwarded-Encrypted: i=1; AL+hErEME6ITW1zV7XTy8vuUNi26pwVBf4H4L8fgejrnRR5jceYNAksL1w8e/gbIOF/OMHi/u5tDnjYlJMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy6bq6RmHHuajndl7orMFY5nMs63GKm6lLjp6/JZGunRfgnDEE
	HmXz/VDux08lkeRJNXwoIYMqiPoZgCWONlAIeXpi+LTt5w4DtGysEoTh
X-Gm-Gg: AZFdTZfTDxXJm4yGiUkZnZfRc8jZDOiao9+UmtNreRNjiv3ffK5BQBXryZydi39EXuz
	cCHNEYKTjA225j67Q9KOELROfwbxoM5kZR074B2uddRiy4O5LJfZA3zGZyEg0VVxB6UyvQ3euht
	CGcQn21+VTI5s4mw4SAKekXz2sSf57clVcjrIKZ2a0d4s0twhf5EahVOcxAl7WXCqRkRjupORgh
	j48iZtqf/S1L1sirpX7RMvTtC9G85eCvUbkOeOSIbU/uNF/eGRqf+7kJMy6nQxwiVrbSJfppa4J
	mxPsZmO73ZbLDGIRanO+Ghs0icJFVNrXeyRqKMz4GB+gR+cea0jMRcZbA8o4QaKq0Mm/VJa4pHR
	3GiMT2EeXQayVI/5trAJl4scZV5u09oLmy591FVBKm0Twnd8kFN4D+joekXd6eKpddaYQb+n/4Q
	ZXKCw39qvHshe6+BX3EDxdGeL+kaxpvDuTNhyXqb4JusxQYQTG/Qq9hfcPrGcjbWvIWrCZ4s/5+
	yRLtGPNdwFyR/FbmbTxKhBY8aZrBVcx14vHT9nAkD9oHTC2aHLKPHRSPAX2W9GFN9WYsRF9A37e
	XUe3vyYPzUd4QOR6Sz+qyWEPZKGHOjE/HpjHBfqwU81g4JfplBzaT7pcTaunxlR/c42kWL0tu23
	YoEHJYS+w8/59RpetkDU6R/wwOnKpZzT0WQqM62IEEVm/Fste3wsV1gKCp9hdq0x7f8LnmRGkRD
	DBhTY71tqekoyspIDvwgW1K70JN5w/IAM=
X-Received: by 2002:a05:651c:31ce:b0:3ab:40b1:c4a4 with SMTP id 38308e7fff4ca-3b3031bc872mr97971fa.14.1796948630534;
        Thu, 10 Dec 2026 16:23:50 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2930e2757sm1852271fa.34.2026.12.10.16.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:23:49 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH RFC 00/12] Qualcomm Type-C support for 1st generation
Date: Fri, 11 Dec 2026 02:23:34 +0200
Message-ID: <20261211002334.666238-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40:19PM +0200, David Heidelberg via B4 Relay wrote:
> This series adds basic USB Type-C support for 1st gen devices, covering
> configurations that do not require VBUS power (e.g. devices using
> externally powered docks).

I tested patches 1-7 on the Xiaomi Mi 9 SE (SDM712, PM660), on 7.3.7,
with a board DT of my own: sink only, data role device, sink PDOs of
5 V and 9 V at 3 A, and the PD PHY supplied from L7B as on the stock
firmware.

- With a PD charger offering 5-20 V at 3 A and PPS, TCPM requested the
  9 V 3 A PDO and reached SNK_READY within half a second, and the
  Discover Identity AMS completed. Sink PDOs of 9 V 2 A and 9 V 1.2 A
  gave contracts of 2 A and 1.2 A. Repeated plugging and unplugging
  over several hours of charger tests caused no trouble.
- On a PC port without PD, TCPM went through the soft and hard resets
  to SNK_READY at 5 V, and the USB peripheral kept working.
- On this board USBIN_ADAPTER_ALLOW_CFG already reads 5 V to 9 V
  (qcom_smbx doesn't write it), so the 9 V PDO needed no charger change.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660), patches 1-7

Two things I saw that may help with the qcom_smbx overlap discussed in
this thread:

The qcom_smbx init sequence clears the power role command bits of
TYPE_C_INTRPT_ENB_SOFTWARE_CTRL (0x1368), which the gen1 backend sets.
The built-in charger normally probes long before the port, but in my
setup it takes the port's power supply as its supplier (for the PD
contract's current), so it probed right after the port registered. Its
init then undid TCPM's CC open during the port reset: CC came back
100 ms into PORT_RESET_WAIT_OFF. TCPM recovered when it started
toggling, but it's one more reason to move that write to the Type-C
driver, as you suggested.

TCPM's port reset at registration opens CC (TYPEC_DISABLE_CMD) for about
a second, and the PM660 starts its BC1.2 detection (APSD) over on
re-attach: TYPE_C_CFG reads 0xc8 here, so APSD_START_ON_CC and
WAIT_FOR_APSD are set, though not by qcom_smbx. On a PC port a
detection then takes about 1.4 s. qcom_smbx reruns APSD every 1.3 s
while it isn't done, so when its status work runs in that window, as it
did when the charger probed right after the port, the detection never
finishes: usb_type returns -EAGAIN and the input current limit stays at
500 mA. That one is for qcom_smbx rather than this series.

Thanks,
Andrey
