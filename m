Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447398;
	b=2TOSswrxlvVYsFAmEzcAJam5XZayqtHan5LTUr6ZYKqkfhVuqDRut9i2puFNeSGfC1QO
	 8NeZyQG36nJ5O6P0WDmzlEeFuThnGUOV8x1v1Qs0RHC6bIM+1Pt0eahBki95xlC4YHIKC
	 F9rUXUv7BLGPBbYpEfk1n+tgpSoh9DyWUgnfbdT1Xz2NFwyTWl37rG9Z1eLi8yiqrwIIq
	 3xuUhyhVz6mwUb6Z9cc48s7JKDy+YOBhcyZJ/IVunFF2RAZsvB9wycU0ultjWGHW4LyC9
	 v4jMU7uR6+awzeH4QxxJHZDBNEjQuNf8sG+ZeAtOknrl/jTES7CQS9Y6V9E05bWIuvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pgDnTCBt1PU6T4jOBEuii/EU83Uj30OjQ0cEeIzjFBE=;
	b=1oLDRfCGuSiaiOuW6otwwLt7US7UGn5lMZiSrXGCugbGAj8ytQdXKEsr6GoPQj1jJy4g
	 pimPghV9+y9/uqckDKFiKNuISFbALbub2u4kdp6YrJaYcoaePyuUMcPo/D7CJG+Zy65Db
	 ekyJfy9iB6keTjT6lx63t630JZCgf/QzNvj1T4X353+VgTHfXHgZk01ckcSCdxPiHZx1N
	 IP+MDAQkR8vLkvfbSrCduntm1OyIuxq8v+Ufa37c2zSmga7/eiA5GuRtrBG7Xj8UNOqZc
	 NarM7+0YTq/Yz2YdNrSG8j7tnH0g1LIoLDJLTzERVQ9Kc0k4q4xcoTbuFOdCFPtBv4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vhvjrzbQ;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A17B606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A17B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vhvjrzbQ
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso2493803a12.3
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447396; x=1799052196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pgDnTCBt1PU6T4jOBEuii/EU83Uj30OjQ0cEeIzjFBE=;
        b=vhvjrzbQCY7Gl18SZO6+6OXMDr2Iyk/svaV0zCkHVnM2+/HRaP+Nv+5emJFBh1tZVK
         fiRMXO+XCWi6bMZ3RvqS2h1uKXBWeIpSaWPoCOZF21BSrFEVDG3+ISCRndlw7WJnk0eP
         9e22+4WYlAn4weDZscZJP8ozlCWee2/ALVyBxiNNE6ihf/1IOn7+rQQY+dWXamymIK8R
         kckUfrshqcDyyZY36sQjHFCSTsgbbXMIaD0pNjax7HE5T+rYk37aUyFZ5tD934emC4uw
         wxh3yfR8HhvFMjSG4TuoKFMM4dbZo4DgsVZHXRDRoB73xfxafeob9CyXPFyqxLGto5V0
         8Fyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447396; x=1799052196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pgDnTCBt1PU6T4jOBEuii/EU83Uj30OjQ0cEeIzjFBE=;
        b=LQ9MTH/6zo+PrrVBKCW2IIhrCkEic2kcbLYg4XVI/pNMPxQI9/P+RczCa7agSzQXPs
         BNqrZhUOA+xvEHcZHZMDf7+SGyWfu/8iJUEmMTj0CpYgstxqNMMYH/S/7y1Tsg9llglA
         ihZDIwV8Tg51qUL6D5J7hVvPK92ABhBzuzqwkNgpdd681FWrH+HG6GYBZDN0N98OcSRI
         CXoZfQrVRR9dSCLfmUgnpxmsFKliWztpuuFLnqQslx+OJx/Y0/j3nDNYCMLPrPNjw/Fw
         R2k0cU/vovIZWSmztfAFwjU2asEckFEpLvysOQtDEhHCMnMWcHHhCYjjZoxgX+XS8lIl
         WYwQ==
X-Forwarded-Encrypted: i=1; AL+hErEOEF288+at06s589mAWDXgwKa2JL7ZIa9QCp8taR6tPWcUi5e8AES3EsQdxmAd20FlwKMxk7MPGCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP2F/UM/yHIAwNXjio1JqDkNkhbvf6VZ8PNJ6X9pNfRKQuHRbW
	i9CosjCMmEBEfXV1EIwGxASZao7MOMWLs28DaAVqX4dlCVrmWW8HNitK
X-Gm-Gg: AZFdTZeqHeBhFfsnXBROE/pRCW8uHzq0vIkJpEZnngIO/5wxuiEnSopQab1qOTM2elT
	z3kW1skCLJbFMoN8z+9PSJL52pFVHEdTzZ2/bdLVNmJFF82uBDDKEUFkPcdq+cHFsCIKW2uHIxw
	28gpAWAQ/a3mVFDTFVkxsE2fvdnLK/5xbEO+p8HwP8LodmbBNpG+Qdb68yBTcLrDWys5zDhLalP
	kQ23dAU++EJaY2B57HlQoCrjOLsGCHhcUm3Rcta5ebSObAa5V23kZ6wuGSoXZ5Ie1/no7CBfe3J
	XWi5Rltt1d4NXtus3QL/nA1ll1cCdSZ2pzGwss2nqKAaInsu0ZIjjsCq6xPxRoZcYyIUhass0G6
	DB5ncAq5Z1qrvYHzKf1jPdgCbALkGUmhcNxPN1GmgcFmYfhkkDy6vZAdTJ8G5GZ/gbasptnixiw
	MQayIepDC3E0V/whjs1YRIX/Xpz63o5oBIsgf2Px5AJ3qu9YWqT9H6T9VJ/6xVqSwKldaAnAffh
	R9A5mKCDKGFswizTI0PPlh9Y0ZVblBAXpl4mqWqXN5nocHf5JITBlYgoUVnUlkDobs/PpfiZJwc
	bfVz8VaMDylbQePiTDMgFjtmgBd68lzQDYaU1QjnG6CdCAtob8r5iuz5Rf5ZhrQzULNswxmyRUM
	KT6FR4Q==
X-Received: by 2002:a05:6402:11ce:b0:6b7:bffa:6f24 with SMTP id 4fb4d7f45d1cf-6d2f9fd6f32mr9023497a12.0.1798447396368;
        Mon, 28 Dec 2026 00:43:16 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm6721837a12.32.2026.12.28.00.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:15 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v4 4/4] usb: typec: qcom-pmic-typec: support wakeup on attach and detach
Date: Mon, 28 Dec 2026 13:43:07 +0500
Message-ID: <20261228084245.10117-2-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <be84f837-5275-46d7-8ebd-263652d52411@linaro.org>
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com> <20261217064441.54496-5-vladislav.poplavskiy2004@gmail.com> <be84f837-5275-46d7-8ebd-263652d52411@linaro.org>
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

> Are we not reacting to events correctly, does TCPM not handle events
> correctly - a plethora of new flags indicates one of those is true.

TCPM handles them fine. The driver could pass it an event before the
mux's I2C bus had resumed, and I used the flags to hold events back.

> In other words, I think we need to go the opposite direction to
> adding flags.

Agreed. All three are gone in v5. It sits on top of the debounce
removal, which I'll send first:

- cc_pending went away with the delayed work.
- suspended: I disable the port interrupts in suspend and enable them
  in resume, like tipd does.
- wake_armed: devm_pm_set_wake_irq() on the attach-detach interrupt,
  so the PM core arms and disarms it.

Testing on the Xiaomi Pad 6 turned up one gap. If the cable changed
after suspend() but before the PM core armed the interrupt, the tablet
slept through it. v5 enables the interrupt again in suspend_noirq(),
which replays the change and aborts the suspend. That worked for three
out of three changes in the gap. Without it, the tablet slept through
all four.
