Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347392;
	b=mrt9/Z5FftCLRSfROGOjwUtncQos2fSjrqQpEooxNeCDtmyJdfI7pivl77pM1RstACg5
	 craNOY0GVMnX3RX4UYdNesNsy7MjwrgvQ8PVE1VwBxWNBYvt9YBhmt8qamFlOOweQOGLR
	 j0czPHVWWl5EkK96vd2p0RsQe2g1Bn3BSKMKTP5oHDbaoVCxIt3sHrehqmyDJXyW0ogEA
	 CktCOkBpN6XyHx6Y/pGnMwmuKsJUS9N5noUANqxJ+I9rELy7ajA0h8bjbaDP71w8FduXy
	 h/lRHmdqyz8OF4knoW/VfFBmk5AudICYyN16CuOjqYxarN2xuiXVulsHqxDwMm5//Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:Date:Subject:To:Cc;
	bh=Yak0bQlFjD6m26yF7w/sYS5xYyhAsdOmZhSfXNZ/0nk=;
	b=mP9Q48CEW+vJnSqd1VoJDmAwAHw+72QmPZSRuOJ9ioRhlN0PjQhRaoTsOjIEimSziGzT
	 1wuOcUXXK9H/aNkwiaJBfqg2j02QRHfOd0JpQzDNQfbun1UMGwrCBrXQ14O4OyM5664ag
	 HXriUHb/Ba1kFRb18pj1F7XN5T2lX1ROrkQwSNnXMzhdXQ9gWIUVK8DhGl6s2LqS6vl+U
	 30jSw+nYX6wGDAFQVkUBPHiFOuLhnhM83SLGRtmXwGd+csgc0KckfLoz/RgnjkLqQYTXo
	 8jAk8ZBKHZAEn32XTOjylSx7eKDlqdz06u1rHF0itwYtzHagotIvw/SOmOT1pXoOxew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOhuDrpg;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94351606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94351606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOhuDrpg
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55abbe80d3so166260566b.3
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347390; x=1797952190; darn=vger.kernel.org;
        h=cc:to:subject:date:from:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yak0bQlFjD6m26yF7w/sYS5xYyhAsdOmZhSfXNZ/0nk=;
        b=gOhuDrpg1EGRuPAXS7ASgtrSQA7eP4CA2I2A64j3b2LQRsub27fYjafPitvB6LmdLK
         L1FKDP+KLod8wh/yfLsZN1wpBeYKJufG6reAkyVIEs0yI3wGSS+IKlt+LDlOcakOIeYy
         F7jSE2jmrdRMN7uylSnCjznHIzURiycCkSwHkL9mWRMl20n5yOdEx0m5gmTWgBRmY5OM
         Tq6zh8MLH6aDyjrZ1TingflHUrDHQ6AFGqT7WRaNjDBwSsWQjTVyljGcidAJQbXQRahg
         s33Xmv14aJcXQNoQAuIxigfe3mbTFfagwnMmwjepEygCIHqH1v3JtK4S/Tqjtdvwuesr
         JGIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347390; x=1797952190;
        h=cc:to:subject:date:from:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yak0bQlFjD6m26yF7w/sYS5xYyhAsdOmZhSfXNZ/0nk=;
        b=HPwLlqXrYcZBHrGD384BsKLERoxKIzGXt+RYT5eOZE+MT5bNAAbiNKU7LpZgfkFvRe
         PkzrDKwiF/JorLEI4//8LqgXgQiIm9Ig443mSxUY99ScSnukd/I3CRi/FOBCPGLj6F/I
         SSWKR0LQ6/E7LenNqWFQGtQB7B61wK5JgH1riQiDxGy/hl/qNJ7yQmpWxBgb31izyoc9
         SahkMTUzpvS4gZc8Ldm36e4w5EWEUrSr4UeoISrfrcb4dEgCBpPOPS6Mlkr1SvrBV9mT
         FOlle1Subj9xIvdB6e+/vf/A++V9YqLeQPcsIAWpj1Jt9LiR2jxi6bLK2Bbu30rCSQO0
         XSZA==
X-Forwarded-Encrypted: i=1; AL+hErHS14vJ3Z1CXWJwq/dw9QPLzBDUIzMpJO3CTVWcP7RZCExvXi8mL43SWzglPk5g6Xp55Ja8ujzeht4=@vger.kernel.org
X-Gm-Message-State: AB4q+uELpBS0G7ivlCKLDtxoKh9dBAO4a1BKGFD8lS7g7WwnuzCg0Ysu
	sWT0cOyEr64FoWkYwFXOkyYITosoH5g9P2Jv0r0nYQkkfvups7d9tiNNcLgWyA==
X-Gm-Gg: AZFdTZeFOKAGSOzvDhS5QGtVtVnAQEox3GGqQa1FvvE4x0ZFBDv6k5DmgjStk2PeDi1
	19hIBs0pN3MP3PbARoKDBLBbL1hRNWTrzz90fU9BkkIZvBzJ3slGb9R/EXSOmvf6s+nP4uy77D4
	XGB+Sw/jPoDwwp7mD5Zg3pu7VCI7ySDubxERZ1h7kfHAqOmHBC+McyIHb+lbjrcM29m7PwiMlUz
	h2Pb31lkBlrOdo+QThrA1DKcTOQjx+lJ4dWWcZ5CiG+xndZ6JfIqhugNp4niRsMTFx2Tr6yP8cE
	lPHREtlLP3jqsxCLRxwDL3RhGwFRF+65CaVeFSnOmARdhXYGtw3QFZz95OpGW52SsU+RVkYLUQ2
	XdSL0oaT1FFYWTiDxxVQHCwW/CPPpI4b1KJzGVYBMGoyMzaWPXFQxtQSdvBTHH47vXJ9E7YUfSg
	yX8duX17OEodwseHf2FfzhCuzFcdQigGb6bsLseuSQkDv+vH39lUFIxx/TlWtSbWFozyp7oOywR
	OoTfI6J9amr28lILm3TCvG0fWoXPhJFqXHYzbqdkVWmfxrYa7TI7/CzCoqNAMGey8ERB/9/pCDK
	aOSEKetDtaIMqayx3X3eJ79EQfhjahIKxZese+zvf8p3qHdW28zh66CxkKQO0HHHZErRyqXWY2w
	vOuyxjCJKCYaUEQ==
X-Received: by 2002:a17:906:518a:20b0:c56:5714:9b79 with SMTP id a640c23a62f3a-c565714a20dmr133494066b.29.1797347389662;
        Tue, 15 Dec 2026 07:09:49 -0800 (PST)
Received: from [127.0.0.1] ([104.28.225.250])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee96sm70470166b.33.2026.12.15.07.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:09:49 -0800 (PST)
Message-ID: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Tue, 15 Dec 2026 20:09:45 +0500
Subject: [PATCH v3 0/4] usb: typec: qcom-pmic-typec: fix Hard Reset recovery, support wakeup
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
    Heikki Krogerus <heikki.krogerus@linux.intel.com>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
    Neil Armstrong <neil.armstrong@linaro.org>,
    linux-usb@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

On a Xiaomi Pad 6 (SM8250, PM8150B), when a USB PD source's first
Source_Capabilities are missed, the contract is never made: the port
stays at 5V until the cable is replugged. Three bugs in the recovery
path cause that. A fourth change keeps a charger plugged in during
suspend from going unnoticed.

1/4 The Type-C block leaves the sink state when VBUS drops, so to TCPM a
    Hard Reset looks like a detach, and it clears its Hard Reset counter.
    Set EXIT_SNK_BASED_ON_CC. This patch comes first, because with 2/4
    alone a source that answers the Hard Reset makes the port loop
    forever (seen: 47 VBUS cycles in about 70 s).
2/4 Hard Reset is sent with the Cable Reset frame type, so the source
    ignores it.
3/4 After such a Hard Reset the PD PHY receives nothing until it is
    reset. Reset it when TCPM turns RX on for a new session, as the
    downstream driver does on every attach.
4/4 spmi-pmic-arb masks and clears non-wakeup interrupts across suspend,
    so an attach or detach during suspend is lost. Make the port wakeup
    capable (off by default), and resync CC and VBUS on resume.

Main reproducer: port wakeup disabled, charger plugged in during s2idle,
resume with the power key. With 4/4 only, TCPM sees the attach, the
adapter stays silent, two "Hard Resets" go out, the adapter never cycles
VBUS, and the port stays at 5V. With 1-4, the first Hard Reset cycles
VBUS and the port is at 9V 0.18 s after VBUS returns.

The series is independent of Neil's "qcom-pmic-typec fixes" v3, which
handles the charger-attached-at-boot case by detaching on probe. It
applies on its own and was also tested together with it.

Based on next-20261214, built with W=1. v3 was tested on a 7.3.8 based
kernel with Neil's v3 on a Xiaomi Pad 6, with a Steam Deck 45W adapter
(fixed PDOs 5/9/15/20V), directly and through a USB-C hub with PD
pass-through:
- boot with the adapter attached: 9V 2.3 s after boot;
- replug while awake: 9V 0.47 s after attach;
- hub attach: 9V 0.52 s, data role swap to host, hub enumerates;
- plug during suspend with wakeup enabled: wakes, 9V 0.59 s after VBUS;
- plug during suspend with wakeup disabled, resume with the power key:
  one Hard Reset, 9V 0.18 s after VBUS returns;
- unplug during suspend: detach seen on resume;
- five suspend/resume cycles with the adapter attached: 9V kept, no
  Hard Reset.
v2 was tested the same way with an Apple 30W adapter.

Not tested: the source role, PD sources other than these, and boards
with an I2C Type-C mux.

Changes in v3:
- 2/4: drop the frame type comment (Konrad). Collect Konrad's
  Reviewed-by.
- 3/4 (Sashiko): serialize RX requests with PHY start and stop, so TCPM
  cannot reset an unpowered PHY during probe or remove; remember RX
  requests made before start; hand the RX buffer to the PHY before the
  frame filter is enabled.
- 4/4 (Sashiko): defer port IRQ notifications while suspended and let
  resume notify TCPM, so a wake IRQ cannot start mux transfers before
  early resume; instead of flushing the CC debounce work, keep a CC
  change that arrives while debouncing pending and replay it when the
  debounce ends.
- Rebased on next-20261214, re-tested on hardware.

Changes in v2:
- 3/4: reset the PHY only when RX goes from off to on; keep the PD PHY
  interrupts disabled and reset_work flushed across the reset.
- 4/4: flush the CC debounce work before resyncing on resume; hold the
  wakeup event for 5 s.

v2: https://lore.kernel.org/r/cover.1796989190.git.vladislav.poplavskiy2004@gmail.com
v1: https://lore.kernel.org/r/cover.1796979655.git.vladislav.poplavskiy2004@gmail.com

Vladislav Poplavskiy (4):
  usb: typec: qcom-pmic-typec: keep the sink attached across a Hard
    Reset
  usb: typec: qcom-pmic-typec: pdphy: send Hard Reset as Hard Reset
  usb: typec: qcom-pmic-typec: pdphy: reset the PHY for each PD session
  usb: typec: qcom-pmic-typec: support wakeup on attach and detach

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c |  25 ++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h |   2 +
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   |  89 ++++++++++--
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 132 +++++++++++++++---
 4 files changed, 214 insertions(+), 34 deletions(-)


base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
-- 
2.56.1
