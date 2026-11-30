Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054662;
	b=EtyHIocJEp+NjGTAsCYqjVDbHggkkDifjRuKPcRQQI7K7erz4QT94wnln5/LAKxXbP/d
	 oaxrhGgF3b4UL3eA5G/2C9oScVhd4e5tfO0pUqcKzAqkj4qYUU+dCn3wkMtFnr3oW/wH0
	 SZz0ica1tDtd/qtcG/IidtkJTyj1VjGP1Qa2ibH3VpBZs/GJFLkHQzI9snUaaExRx5VdI
	 ML700064vH97V1k6N19+uS7OdUmSTCrV8l1thaN5aQstqQdSjT44pbIxXBPwlzqAgWclQ
	 jIoJOIDuwmdPZu21hSa2pSorn7zbR0zdDQvKA3zSWdX3vpv8OW/BWVHSyskfGAWB25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Bb2pym3bBKQeRbVNzF+zsD/n5YguUpy2kpoK31bBF34=;
	b=zRpbfoc3JhpyLa/Zb1YnhL0grCypRUIfnNpnYXp5h7XjGLSBZ/wb0VpSCPOVgwwuR+50
	 cm+K9/LpNIgFWuAxDmPr09iexSboFbC6BKgrd6B2t+ID1v0z10RUh8Qp63czTUxDcCgPj
	 nT/j0zecg5PGUeesjvDbIELJ7Kh/i9F+q0seVs4+aSoim8/j6ue2rTkFsIsAnmcqS3Wwg
	 g8/CeUDI1uT9cgUPmQ5pYjQrCNWOVSGDKHIfvlfG7z+HmKLBp/IZXs1IeDS3iZt9YuqIZ
	 4Oh+h1jRNvgjOGkt2AaTzAnIwk/3iKVzyogfLOH3c+Or0zTuGM3b27ZMCK4u3K9bkGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qxnSdZQX;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D608D606A329
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 16:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D608D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qxnSdZQX
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c513a854320so770060766b.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 08:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054660; x=1796659460; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Bb2pym3bBKQeRbVNzF+zsD/n5YguUpy2kpoK31bBF34=;
        b=qxnSdZQXP6eW8l3E30GRVkTpJ6MQj4b6qdfGoHfx7dTos+j+gNdnOr3Rxt+KhLdL/q
         Yc0pdEWAvs/7rfxDzHYOrKbUzH6vZvUflmY23Xt+D2G9AapS1f/VL6xauwGsB/4bUwmu
         kwKTAKvAFgyaGtx0CgFmJI/1yTzkWZZfoNmEWSVqmPMuOS8s8hl7ramsJ+nqwib6+GDB
         RQgmOTNdHqF2sqzuy27/n/gZolpBULcwZKxoYIp+reSPwueHyQoShd6O049vdIYEWCHh
         jx8rM9mL0s3Ir2aiuV8ZI1DUc8qOGHxWKr5VLj1SbsZtavz+NNnHpKyWEM7T4N9/wDJg
         MAJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054660; x=1796659460;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bb2pym3bBKQeRbVNzF+zsD/n5YguUpy2kpoK31bBF34=;
        b=cU9QotE3mEUFGWxxr6FwzYSU1kQKuTt128kohKlbJVkAyqBvwYhNqEkdDlq3fL1YwO
         ZaS4OhxG2ZBJQdqluk97bXnnMkQs1cnCuKVY3D64m4Jun/GaAkuFOm7QAe88JYXFuUds
         0izZM6Z/dA5/wUReplTkHBR3kqUrdz4G1HP6sWG6TXLvBOMUvz6Kuro3IDI8AX6t2pzM
         IsWDVSdFtQenLAJMjMucNYyLG7S/xb566IL6ew2qh9UskDJdxA4iR6fBlTT4snCg6Wfu
         irnpJvtoqqvDAtCgTRoz+8o8BULLwFZDzCJ8zqiejICOWFp781p+AaTLED46oNBjSIKW
         QevQ==
X-Forwarded-Encrypted: i=1; AL+hErFAfMekcNdzVcKTbjDELnEP8BgDujku8/NtDHfpXTWf1sJkH/5q+P5EJHe5hGgaZtWc1Bptrl6aj5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cV3M5aZVCHd4+PeH9TzwJSM5bsCZMfUPyS3OAHCpEH6AII2Wq
	WmRDpNxjmjFXIX2cle/93WN7bm/5h5SKte8f4NZ6zF7bJL8F/173n9Pj9mquuvDhygI=
X-Gm-Gg: AZFdTZdwPwWIxu6s9PInOfnjRjxgk/nZAp34xpZtvLk8R5gZYXv7LfouvjteR5u7Tsq
	iKPWz9TABz7wFt83hP5w60nbeWGN8zRbaSx1aS+6EkL1QJqE96Srxz9yiVSaEPM9i73saKJ8Ar+
	mmJ8dyj+ZBSf5b7FIHdi6jkSvoumK6A+oZMSa5mo14dpoe0G1i3/ESW8N/bpYeiprLEmHvvC0Lg
	PwbRAwYRXAKMlXl/jF2rPtY9ZcoJ4hbQWQW91vaGHwPSyzZqYfCryv+eS9fh+92L7z8cbpf3rsf
	XxspdYocIYpy+Rpg/rqPmzQ7xOW1/2ed42njwmdVj5gbgabINMXrPeDgHRjY9BzpPtPh9u6p8Ia
	yLQlml3I/x9Z0mPTFPne2qmeAkgRo5vh69XUIx+MJLucYgspjfoZp8je8xuXNigv2U7ok2koT+6
	tiOpwBCOb/xhFnX2en5SMB/S7yDFtVJHpJEO38Wvyi9eBWkKAQoQ77EbZrFQpn8TIir6wrUU27Y
	xNQ8BXiMiuq8EEpm2V9bDCTcGM5w/r6eNWIoxpYiNfGpg2xfkGXVWSKmx6ohq83wwRCTK5WFflH
	mKlZkA6X0eVUl0StDkXMnQJ6nORv2yls8RaWbXjHhx6S+WqWMKTftFYV9jPHjes8eCNNqYtEKeB
	w/Q1ud7kYsvq4K2TZMg==
X-Received: by 2002:a17:906:7b48:b0:c26:1648:a062 with SMTP id a640c23a62f3a-c513a9ae0d9mr2075495866b.29.1796054659715;
        Mon, 30 Nov 2026 08:04:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:18 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v3 0/4] usb: typec: tcpm/tcpci_maxim: lockdep, wakeup and
 vbus regulator fixes
Date: Mon, 30 Nov 2026 16:03:58 +0000
Message-Id: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAG6eDWsC/3XM0Q6CIBiG4VtxHEfjR5DoqPtoHYCi/luJA0c25
 72HHlVbh9+3Pe9CogvoIjkXCwkuYUQ/5FEeClL3ZugcxSZvwhmvAHhJH2ZWSklNnwYnCkwr0Yq
 6BN6QbMbgWpz33vWWd49x8uG15xNs779SAspo1RopjJJgrbrccTDBH33oyJZK/JPLX84z1xqE1
 SdZM2a/+Lqub99jvSfqAAAA
X-Change-ID: 20261123-max77759-wait-10974f4c312d
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Badhri Jagan Sridharan <badhri@google.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 Amit Sunil Dhamne <amitsd@google.com>, kernel-team@android.com, 
 linux-usb@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Hi,

These four patches fix a lockdep invalid wait context splat, a
probe/unbind wakeup-event race, and two vbus regulator lifetime and
logging bugs in the Maxim 77759 TCPCI driver:

- Call pm_wakeup_event() from the threaded IRQ handler instead of the
  hard IRQ handler (the driver uses IRQF_ONESHOT, so the primary handler
  runs in hard IRQ context even on PREEMPT_RT).
- Initialise device wakeup before requesting the IRQ, so a pending alert
  or an interrupt during unbind cannot miss recording a wakeup event.
- Fix a vbus regulator use-after-free on driver unbind.
- Drop an irrelevant error message when VBUS sourcing is not requested.

Tested on Pixel 6 (Oriole) with CONFIG_PROVE_RAW_LOCK_NESTING=y enabled,
including tcpci_maxim module unload and reload cycles.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- collect Heikki's Acked-by on patch 3
- also add Cc: stable@vger.kernel.org to patch 4/4
- Link to v2: https://lore.kernel.org/r/20261125-max77759-wait-v2-0-9914b985c00b@linaro.org

Changes in v2:
- add patches for two more issues, a UAF and a spurious irrelevant
  warning
- collect Heikki's Acked-by on patches 1 and 2.
- rebase onto next-20261123.
- Link to v1: https://lore.kernel.org/r/20261123-max77759-wait-v1-0-6fa54a751bb7@linaro.org

---
André Draszik (4):
      usb: typec: tcpm/tcpci_maxim: fix invalid wait context
      usb: typec: tcpm/tcpci_maxim: init wakeup before irq
      usb: typec: tcpm/tcpci_maxim: fix vbus regulator UAF on unbind
      usb: typec: tcpm/tcpci_maxim: only complain about vbus when sourcing

 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 62 +++++++++++++++++--------------
 1 file changed, 35 insertions(+), 27 deletions(-)
---
base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
change-id: 20261123-max77759-wait-10974f4c312d

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

