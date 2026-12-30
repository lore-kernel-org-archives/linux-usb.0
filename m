Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627806;
	b=1Q4i8wHs7sTZe9BgDGP10QGgxEO4r5pK8sIU0E5S9B9fMrskpbqDWpLzh6isJjefarmV
	 3ZLNnn8NEOwde+z/QVvUR9y0ZVzqCc/Y9u3AfhMF6asfb17IwDIYgi+KAcYwFSoP4Mpq4
	 38P7khidaa1jt/lqvRDSq2noctrwrylIIlgSIwAxVZVqcm+A6vTYcIzmrtbWv1hYHPEpq
	 62jMeGNYqpBBP1N3nnUeHScLQLHVmgI6aNjbK5lLvb796tZJyOKID0SVfSBzFDtt/0Vr5
	 wI4PoYhY1ZNdgNEUigHSRMdvpREQh+JCAua0ZfSkd4avUDIl1QRx50ZOUXsT9mt3Y0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=id7XM8n1YoekHJEZlnhOZ1r5kChMWDgFNOFmMAu7ZTw=;
	b=IcTmqUhksp/i938UYy+dE1qaP9G297RGSTigUTD57dhzBi9Joazvb9JrHRJJnOMm0CAt
	 //9A2Qv/VIUqugc7LCHddh3F2X9eN+3y1m3a0zxl304Za5cqg33PklTq3Q431YlC9uSoJ
	 NYajUFdKi16jvwpJP5LJjzK3lg7OUjuKXmsF4gIEbWlqQUdLBqqWUpLv72xoK/Vbxxs82
	 vygLer5woQw3/O9dlp/CBKru1xX+1Rt8hsSiWsHChbv3tWdNUhicmH3p1WfyqUGIH7BRS
	 PjEUK1V6a7OxUbb0pDgwLv48IZ5YWnRzVUkw7ac9m5A29N4sZdemwdORidsEP+YDxyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCBwy3wv;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C3F606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCBwy3wv
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ca0025c1so1102762166b.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627805; x=1799232605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=id7XM8n1YoekHJEZlnhOZ1r5kChMWDgFNOFmMAu7ZTw=;
        b=eCBwy3wvXInUWkO2aBQkxTWKVpeM4RToEXhEZB0KmoBlSDtMTZi6LNmPnWNbxtFnzw
         eqyy16rjgipDc3Z355AKuASNMq3nBOM75cpkJ2+MzlYf/2Qf/NIcit/2wDHtoQWHhCkC
         LIaIMNUQuy5jtNLOY8wU+uC+5TTcTc+BRzDernzuTsGem0z3Kh5q8GT8kDhEOTqQRenu
         4qNqa1gMgQ24+0TZBKKx1d0WPVhCEW4xTmEUXmk2AJKBPozWPRHrVLdlSra/gKxzpCmx
         DkQwe/u64TwHdyDGyKJGiiQwZv6NNUsWIPsiMynqwMvHZ2nFLS/riBIqgMZ4883rbXBs
         iJGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627805; x=1799232605;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=id7XM8n1YoekHJEZlnhOZ1r5kChMWDgFNOFmMAu7ZTw=;
        b=e2G7gsWBDAtdbrmyLmA+/olzRuzu2N64KURU/jv5qLGHme/YxGZ/nO6agWazjZWEAG
         k/b0LpA6gnNuPTbUrjX004SfYeeEP0ZXve35iO4JWarRxEk4h9s65/avQVWnTSpnSgUf
         Zzs6s2DBKj3ul8fP9OH2RyGjkGjxQOQ+4GF2FmaOjshDc8heFOKRML+Lc1KN7JoJ/Jjc
         KZ0VRbUsv1Bux5rIxaqND2HGb46p8JWZWx9IjeKscZsWjOMVfBS9s6Pc77MiKGUOaai7
         z24s6pi/D2h1bcVFqDRN8C33a15C5tseNdOa36wTBeop6qlMIq0UR/q97mZ5JPfi8N2W
         yl+A==
X-Forwarded-Encrypted: i=1; AL+hErGm/JywGHOF1IgU98M0tHXUASt32xxeiilheybyZ59traC/x5hDnD5hcwEkF2qAEuza9JUppJI3tNI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF4oVQXHrxLi+uymkCWEvm7iqqkHY0NumMX+lF26WYuyhHsg3O
	niOCbJvpp2X29fMKEBUPGK5nywqfeMvtzUfaDcv67pTEueVCvOprjoXJ
X-Gm-Gg: AZFdTZeCzgNCUX3SODaN/aiB8YL4z+EqVDcAW3RgYlpT6oAY8tV1pCKfht4iaOGOsrr
	K8xoH8nzzuBoSuQ1/GEvxh8tyWqEdbXyrxTG5d7v0+Fh+fsFu1L9535p/0tdY81IkbaeWNZbQIS
	MLOkZ6kBd0ThfravYm4S7l+Zg6XmM60HWBatof8ptkxhY+hPKRNRE748D2XTHoJAiV6ZvBilh08
	hb+Ax6jZPzVtUHx54fx8Th8qEHX+3Wnc81+nvM0zBPSORCDJ57LN06L0T8cZ1bUFrC/oX5VlKUZ
	8EPLaPHj55VPRMZQvCjb2ooXF4psqsp8yWq7eDyoFjsw0V9yKuSvEhfoX0TBxHgy/rFNUkSXAOs
	BDVBQ4ungccqhkIs8BJDp2GTYYpuVwoWZM5H+WWtWFrgywwOzHMCqmN50ARac48R2P06dmX2sPt
	nQv5BCStkMhpR2j9+CNxHjDJtZARdlsJ7aSrbC8KpvuNOQJDdW1UETFc2kCbE2HRDy+206FmpH/
	BT724jHtFUweZvfTVMBKRYrJfLDvs+Qse8qfg1vZ40CLbKyXQLezZgKqaYI6ngppYyRVXDp4+pD
	XekBLnf5+FWRhlgLtGWL+yS78OHYk0QQoxBCyXR5KeNi3t7DH27BnhXDPcdccjKAWel9zfgGibp
	PTN3yag==
X-Received: by 2002:a17:907:3f1b:b0:c56:b7ff:10ac with SMTP id a640c23a62f3a-c59ea7d0c4fmr1591609966b.14.1798627804851;
        Wed, 30 Dec 2026 02:50:04 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a52df1104sm327548366b.2.2026.12.30.02.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:04 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 0/6] usb: typec: qcom-pmic-typec: fix charger detach and Hard Reset recovery
Date: Wed, 30 Dec 2026 15:49:54 +0500
Message-ID: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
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

If I plug a charger into a suspended Xiaomi Pad 6, it sometimes stays
at 5 V until I unplug it and try again. When TCPM tries to recover, the
PM8150B sends a Cable Reset instead of a Hard Reset.

Patches 1 and 2 are the CC debounce fixes from v3. Patches 3 and 4
fix Hard Reset. Patch 5 starts the PHY before enabling port IRQs.
Patch 6 ties PHY enablement to RX.

I tested on a Xiaomi Pad 6 running 7.3.8 with Rakesh Kota's wakeup
patch and Neil Armstrong's PHY stop and port detach patches. The
latter force a 200 ms disconnect at probe.

Without patches 1 and 2, the driver reported default Rp on both
charger unplugs during suspend. On one unplug, VBUS went low but
sysfs still showed a partner and 9 V four seconds after resume.

With all six patches, the Apple 30 W adapter negotiated 9 V on all
four plugs during suspend. TCPM detected all four unplugs.
I also built the driver after each patch on next-20261214.

To test recovery, I dropped one Accept message from the adapter in each
of eight redetections. In four runs TCPM sent two Hard Resets each. The
adapter cycled VBUS every time and TCPM didn't see a detach. In the
other four, TCPM recovered with Soft Resets. All eight ended at 9 V.

I forced 16 charger redetections through port_type. Each time I
saw a CC handler run after I sampled DEBOUNCE_DONE set. All 32
get_cc() calls returned zero, so this didn't exercise -EBUSY.
I haven't repeated this test with a hub.

Changes since v5:
- 1/6, 2/6: New here, unchanged from the CC debounce series v3.
- 3/6, 4/6: No change.
- 5/6: Say in the log how the port interrupts reach TCPM
  (Bryan O'Donoghue).
- 6/6: Don't change the return value of reset_off() (Bryan O'Donoghue).
- Drop the wakeup patch. Rakesh Kota's series covers it:
  https://lore.kernel.org/r/20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com
  I needed a three-way merge to apply his 2/2 on top.

v5: https://lore.kernel.org/r/20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com
CC debounce v3: https://lore.kernel.org/r/20261228084245.30213-1-vladislav.poplavskiy2004@gmail.com

Vladislav Poplavskiy (6):
      usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
      usb: typec: qcom-pmic-typec: drop the software CC debounce
      usb: typec: qcom-pmic-typec: keep the sink attached during Hard Reset
      usb: typec: qcom-pmic-typec: pdphy: fix the Hard Reset frame type
      usb: typec: qcom-pmic-typec: start the PD PHY before the port
      usb: typec: qcom-pmic-typec: pdphy: turn the PHY off with RX

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 15 ++--
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 56 ++++++--------
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 74 ++++++-------------
 3 files changed, 55 insertions(+), 90 deletions(-)

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.50.1
