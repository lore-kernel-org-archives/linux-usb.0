Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570846;
	b=OKV7Rr+bwRLED2LYe+mka/ey4TLoLpNPxw+iEkMOO2eEmuAnqBTuDXpbeFepobiLZHED
	 8idAarJ43OI8blNQ8rYZwngIefnaPQ7wS8dMSymMusdGd8Z2TsFkFolstu0uIQOoysdYb
	 MqR9fElEqzFaTACGNwAXYKFHf7/NPB6WwUuwJp/J+/m3a0MYjf4RpHiNFeGSogEdSISCw
	 M/C5XfL3HlgugfA3XfslmaCM543HC7YeYpc60NT5R5tE0KBzr6jsoOzM6t98UAYjbeUwj
	 GjwIDUXkHnbNGhO+GUcB3xGKXoY7wNySgNRwBIkVvP7ErGnS8dN5SwivcS7Dt8RRuvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 From:To:Cc:Subject:In-Reply-To:References;
	bh=50xMEk1C5lrTqAw+0AheF4TZ/PxNumRbjrpYXs97L7A=;
	b=PQSIlk35dSZxlynl0Fept0trO8MOO1pzpwOpauy5ot9U3sEf4j2rFhEQfMv0hE/l2cvH
	 im09O+A2BWhkR75l2axAVqdwjwv1zL8V8b28vxpm/hAwMApk/KUm+Geb0tdCHSOfxOu+2
	 Dye8kBK9nIyLVRUVoTVGIZL70oKiY1m0BMbU7nmi3F+jxLCalIZEuBGGEuVkAQPjqEMO/
	 ijmo6eymOAiZ62yp8SHtvdBmBLttXCfI/8OrXVyL6cGzgRHMCXZl4tSO+B7X3tgMeYqdx
	 TxBMav6uMMLayLkmo/xRAutR6STAOHu69dRwLCxNpx6aZXWcrdieDKJTM4jrzGboDfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rytTA/zJ";
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC50606A31D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 05:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rytTA/zJ
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1960331a12.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 21:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797570844; x=1798175644; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50xMEk1C5lrTqAw+0AheF4TZ/PxNumRbjrpYXs97L7A=;
        b=rytTA/zJI5SGF3r7bHjld+Ob7mcDxfm1fBpMOjd6NJ7VQ9Ys0g8bhANzCbdwmqXXjX
         +XjM6nE9xXsklZWlav8lfMbHuQYS1vn4Q4rDgO4d7jj8giBNnY8XwL8M9xvMZd7XQYpF
         n6s/J+EclHQZWboiaYVOjJvs/oXck40FpnxmOeHxmgIyARrKzFpeiv8VdQQjUAzjChVZ
         Y4UC5cBEzdVW/B0CK2C6VzAnM24Wo4SKYkNm84y1ug2X8uVXIprrMllsmA0dciVd+5jA
         ayhOEnvxUA47/c7x/9Q7naKJg2lJ37jQaJEqw94r3ATcHiqwInaHQ1DjXOAd1hm0R8qg
         6gNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570844; x=1798175644;
        h=references:in-reply-to:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50xMEk1C5lrTqAw+0AheF4TZ/PxNumRbjrpYXs97L7A=;
        b=b66JmDahZDA33HuykGhnc4UU6rzsMPrGNQ6PdM+RCXsx7dX9EGyPNyjKerheDuDTXP
         Ov1sPohwfQIHDHiXNDWORbBn+EXYwUOxVSHDkJJmj1sDQw1pj07U8OiUHZ4p5P0tAjF3
         gCOzckivVt4C17fpTDyq7ZikSW6mv68VcWeVRbOyyGlgJjadxCjSwuLDn0PUaYBmy6Fy
         Ordl5CDJ+BhVTom6p7EZ/qv4Ug86mHDDPa9rbh+DR7sMC+YX70PsV1amN8UbNCLO5t+i
         nnq95h+oEYySkrJ6SgHMGgRd9Gl4Gcr6l7Yepc3eIkq1fQwZCVAPQKRkeBq2nQBS1p7O
         dbhA==
X-Forwarded-Encrypted: i=1; AL+hErFbb27Mj3IzTTFlW9mbJE/J2GePN5A7awa0aC98JpYb2tobnArCRIowLeY5vYIQkA0j/7CbKDuEuQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5KpYIg6KHseBSt+YQmCQpTXzmtG6KMQPQkT9lRfMnv3Kww6g7
	0IYzk/KL+nB0gV3yX1+WLHB4Op9auFwbg/JJDgWJfQu566UrHfMa8oAz
X-Gm-Gg: AZFdTZeIRPuXHCGUYI5ZCR7j0FZlB9rLV0RRVzVEyaN583sA/9GkzdBbykdT1220CjC
	ZL3wHopG0jmGixWw3xTLdVvhy0iXR5RLDVpdM+Rgh8FQBEY+zpsFzGdA2WfXJIYtQlxuqMTDRja
	q2Up//5M35dHf1FUp61iMyCI/u39MLXKNfo27AUeWc1USxXKYRRBBV5XVxZYNJEnOUwc0LnbKkh
	+yEX9LaFWoYq9tg9kDYMmoU6CBjGxUR66SFzCej/OBMQodfPCksYp8iUqSDIdqtAQdzYd7MxPKx
	OUR6HRQ+NBbgU0REpYxzG0AZfShx9WH9ljU3GFB3hy7uoqaEfi8QEv2LYsTr7u9O7CTzseQ3IOD
	xcRN8Fm4RBhLx6o/Kkwixq7FycGBokZdTUKG1AfnPrt0vYUizD/1WaPbliZ1Oql2ApPrk5XlJeM
	NN89DBgLxUc8nAJmixIwKDg9l4uWg7ZeuoHe1ky/u/qARqX3OtdkCCxwfba03+ErFl35JDemBU9
	ziZMrU5AahlbYD5Ug1AzROZ/Ot3e+PKcXVP0nZ/3hGHLb1enp30ADf8+v03dA5ZIUclHX+7hPkh
	TzbF9MJEv9nto9OHR9B7NLZW2iBoqqElnRoEFM7TeuqReOffXz5MAENbcx4vWvUz9ex3+Q2nPV9
	ouCVWFEY=
X-Received: by 2002:a05:6402:2346:b0:6bb:1516:8738 with SMTP id 4fb4d7f45d1cf-6cb3557d81dmr2543571a12.43.1797570843944;
        Thu, 17 Dec 2026 21:14:03 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3587636a12.31.2026.12.17.21.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:14:02 -0800 (PST)
Date: Fri, 18 Dec 2026 10:13:57 +0500
Message-ID: <179757083785.32226.793999971765487776@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
    Neil Armstrong <neil.armstrong@linaro.org>,
    linux-usb@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
In-Reply-To: <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org>
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
 <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org>

> Does the unpatched driver show
>
> "unexpected snk status 00"

Yes. I unplugged the charger from the hub three times and saw the
warning each time on my Xiaomi Pad 6. I used the 7.3.8 driver with
only IRQ logging added.

I removed debouncing_cc and the delayed work as you suggested.
With that change on top of v2 and my Hard Reset and wakeup series,
the tablet powered the hub both times I unplugged the charger.

Thanks, the register dump helped narrow this down. I got the same
readings on all three attempts with the stock driver.

  debouncing_cc=0 SNK_STATUS=00 SRC_STATUS=00 STATE_MACHINE_STATUS=01
  SM_STATUS=19 MISC_STATUS=83 LEGACY_CABLE_STATUS=04

TYPEC_DEBOUNCE_DONE was clear each time, but get_cc() still read
SNK_STATUS as zero and reported default Rp. On the failed attempt
the last "Debounce cc complete" was 8.8 seconds earlier.

The first two times TCPM saw Rp in SNK_READY, then handled VBUS loss and
resumed toggling. The third time it handled VBUS loss first and saw
Rp in SNK_UNATTACHED. By the time Rd appeared 319 ms later, TCPM
was stuck in SNK_DEBOUNCED waiting for VBUS.

> Do you have a protocol analyser ?

No, just the register dumps and the TCPM log.
