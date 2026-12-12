Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110137;
	b=Es487+J9KE+iV9B/neYXRZbPibgFQU/LPAg1ChKBYwzeDN9tBpQcSpLczowLvz7FbrCD
	 Uej+lPAoq0vcDuy+qDSS3VYHIQ6aq5kRQLpqCzur3I3iqQcJyqB9+nuKqoGbeuUgQg6LP
	 i0Adojrb0oshm0l22k21iaE34D7FHCLwUBlAptQjDMElynXgYZNJQtFk7eaXMSJOoDt56
	 B1p6rV4JK59z5VdcbR4pHi9SR0obJo5QEoYmYYwldPyHkOZOF85Y801xxTww0XCUxX5oU
	 CJAzoCUd/UAxpFrXRZEX9h+7598vc/7JeLP1a8i9AD4hllbmo5rGWYaZZNXHTiyKqvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ONbjQOWlqQuxdpu8WuSelCBIwCDODYh3587Cg23rEvI=;
	b=hMGruNYBR+up5/XYnAkfrAw3yxoQC4pxppqDdzKTusOhCeAEt1eX3i/eopglaCuLk1+9
	 t+zhf4v9fWuQ6bzBsVwm1NdQCRxhk2xRpJOsIySkBYmxDk5dNslubT1HrCIjY6d8vU8uJ
	 dH4aUR7GDo8SEIIyKROAmXcbs+iry6B/OV3c3yfIOCbyOkrVEhNom1kmSpzvETmM0eRiu
	 KFwvnHbm2bMwItgd0ZR7OsO3Xhq74pXttrY5mGgEtpborIcYGnxNIn3qcYBvZ4Cz89XLU
	 v1ys7a6rLHq1XmO+xMwKYgl1BLufrQCayqi6GB9/INzVl3f+rmCyYX9QfP8X6QZASHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMIS4pqb;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF70606A327
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 21:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF70606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMIS4pqb
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so533745e9.0
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110135; x=1797714935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ONbjQOWlqQuxdpu8WuSelCBIwCDODYh3587Cg23rEvI=;
        b=MMIS4pqbatj6MsiHIygdmfrnmngYS6LpMpWFW3A9MAlLuuPR6Mo8vukqhM+EwJuSVp
         uyTnayi1UCJJntYy/b6yD2OPknOdUQLoz0tKXu7zRoIfYj9J2b343+RhknaK63KkKwk1
         pHkNMxfOsPTbvFv16Qoi2dh0xrc/35x5exoCD5Qq23O2GIFX7BSg+YRtW2lIZ/wr/eEe
         RiyRsipefihdpEbDcsuxwcAthIn4HxCOy/tjz0Ym1xmtR5LPIBdU/Lv6FZEXQ98fD8i9
         0VdeINWLw8RLraL4P9S570gpaqWa3l1eM3mXAs0EAHS8LaKbN0wHWbYl3EOF5Zj+N9gm
         lveg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110135; x=1797714935;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONbjQOWlqQuxdpu8WuSelCBIwCDODYh3587Cg23rEvI=;
        b=IyNVlOb7pEdc5McyzlzLdYZ/UFenKQjLLWYiLxNjIB68IJa7f8pIPnf9sH6L3qXHBC
         fWdvpyexMQVhioS04fIGbwPJ1w+iF9XdZOSmxzlS6+oB4WZRcCFnYy62MwCii0RZWoP5
         imz5QX2cPknAJooVUa915SzerdHMLetwenf6UkcMqlO+r+kLR6r0eDxP2KDwIvplveXg
         pH34YGOsVOmTnoC2+gv2Cql3eDw6XcT8oGdrlA+r0LrEk55u2akcifRzR5SRz6VPmGhd
         cAivCNJRoI+KFivOJe7d1NWQknlpa5jTdlkYThuXszbT2rJQ1CneMKNqickxcyW1uxF4
         lf1Q==
X-Forwarded-Encrypted: i=1; AL+hErHBSnk0MNNL0yz7HkOM38hXEJW9A4qvCkuRbmPRfz9c2kdADS7Ggi1ZFWY+uTsYX2pwyVLMSMFKDW0=@vger.kernel.org
X-Gm-Message-State: APuU4Z956ZIGoP48UcmPZVCM8t6nEK2MW9lm7l25OojEjOOk8//hdG3C
	9u5HWdXyx/lJ3NW2pNzalACCsot0y4niB5vt42uiSekrHbtL0acSzYWw
X-Gm-Gg: AZFdTZfMsLaD8BYoP6GlZku9lbb1JyvuFV4ZXwf6RJ95Ar4NIdYmsADVzr8eR7Dls4Y
	Mb7enHJgq3PGJbNJvuRHhe2KxDHfurWXuNN36Z1lEepIAmqhjV3ZfueqIXzBihFD5i63yV9yk+L
	6aeIk7CjrW1F+n3TSGwCdSmvYqKNnan15cwbpQPFfaXp51wQnuOKXU4reN3+9EXoonUQ4rZQD4A
	F8VKXExmJC8AYTO8OL2hdCufT1hBCqtr3Z2AhR9ztvmDybkWJOXIekJCI6R5ZU92j+U2Uz0tFI7
	VtzO6NHHafuy1CRi1Uxhv8Q91fqEgsC33c4Klajczot8oJcuDr0+Ta0nFpb9MNDmsivg00yM0WV
	k5SOcuUVQZeHGIrvb31mEZGMtSajFiL81rjDNVSAR5G1mE4Cf00L+57jFTDmZzJkPvVW/GCQzbG
	bbZRpfwiCyljHwHCUE+X//cITrnTxhF/gco1hHcZDmGMlvkJwwKnN4v2aOFbmDE7GmKBMxp7jE/
	VtVgGtYULTJ0T41y7HZIlZFX1Du6ws+pYegKGr7lV5ekXBQPdVSEQn3+0lKBUl/Mg/L7eNOtWiK
	vxzTDYh8qget1fgNEZ3Qjkny7ujX2Y2yaasfXoPb
X-Received: by 2002:a05:600c:8b0a:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bc368d30ffmr32794615e9.33.1797110135408;
        Sat, 12 Dec 2026 13:15:35 -0800 (PST)
Received: from foxbook (bfh136.neoplus.adsl.tpnet.pl. [83.28.45.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm139979645e9.5.2026.12.12.13.15.34
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sat, 12 Dec 2026 13:15:35 -0800 (PST)
Date: Sat, 12 Dec 2026 22:15:44 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Saad Ahmed <saadahmedcronos@gmail.com>
Cc: Greg KH <gregkh@linuxfoundation.org>, dennis@dsine.de,
 mathias.nyman@linux.intel.com, patches@lists.linux.dev, sashal@kernel.org,
 stable@kernel.org, stable@vger.kernel.org, yiyu@yiyuzhou.io,
 linux-usb@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
Message-ID: <20261212221544.03471703.michal.pecio@gmail.com>
In-Reply-To: <4c4fb100-4850-4e10-a64d-b50f1adf8aee@gmail.com>
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
	<8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
	<2026121226-rifling-princess-ba0b@gregkh>
	<4c4fb100-4850-4e10-a64d-b50f1adf8aee@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 22:03:57 +0500, Saad Ahmed wrote:
> On 12/12/26 9:09 PM, Greg KH wrote:
> > On Sat, Dec 12, 2026 at 07:19:24PM +0500, Saad Ahmed wrote:  
> >> Adding linux-usb, the regressions list, and Michal Pecio, who I
> >> missed on the original report. The full report is here:
> >>
> >> https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/  
> > 
> > Always properly quote emails, otherwise we know this is just a
> > LLM-generated report :(  
> 
> I am sorry and I'll be transparent about the report being LLM generated
> (this email however, isn't) but not properly quoting the email was my
> mistake as I used the mailto link without knowing that I was supposed
> to quote because this is my first time using this system.

Hi,

Not sure if Greg had an issue with how your original report was posted,
or with the follow-up which only provided a link to the report and no
quote of what the problem is.

Long story short, you have a dveice which worked on 7.3.7 but no longer
works on 7.3.8 and you suspect that

  6895dbdc19d9 ("xhci: give back TDs and clean up ep0 after disconnect")

is to blame. It would help to confirm this by reverting the suspect.

It may also help to post dmesg from good and bad kernel with xhci-hcd
dynamic debug enabled. Just in case, please use the same USB port on
both kernels (doesn't seem to be the case in the original report) and
include log timestamps. Enable dynamic debug before connecting:

  echo 'module xhci_hcd +p' >/proc/dynamic_debug/control
  echo 'module usbcore +p' >/proc/dynamic_debug/control

Regards,
Michal
