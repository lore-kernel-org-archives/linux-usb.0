Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661286;
	b=fwO51xyyy7g0K+dR2Ti2b829DIgrst+iCoGAO/fC1Up/1vqD36zOiIvwm9YyRBHmKFZk
	 8BuofGZIOvJV7e62X+p+hvFmOhKWgLpKX0myyAhHqfzEjuDbmW0XvAUGRh1WFrjIWz2bS
	 t/IW9N8GqpVLdb7SHAtgapFUSfb0yJ8rQtFwKNB2934KSzubPn3tJECsfaSgIy9ubom2U
	 sGDcp3x5Byj+K0AUa+pZRqN94NYvWFtT7g2UOhk6bLxfvYHms3cKMKHAb/pe6FVngtMIX
	 bztN5nSrx/4AgtdgA7BpfWGguAXvOyhJibwRAahJTI2A2o/UkL2RoIOJN/Gp3tSCJdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Developer-Key:X-Developer-Signature:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type;
	bh=nddoAaDRiFfxTeh+GQ8yhYRc6g9MyQVBsFu1HPjBIt4=;
	b=XAcuRN1h4Zac1KCKquHBpBzHHwpiHuWlM3zU8n4QtVdQqfntzTGrOq+x30d1o0VdF4iP
	 +B2+ounAjfyAPpU5K5moleacWoTqJmsy7wiNWsB2ksJxk7Dd5eSB5BeKg9DTt30ZIoycT
	 J81JylNlMNpAFsGkpsKiQNjzIZcNMYwt0PogkP2DNkJMHDytmPl3my30HnihC7h9bof3r
	 1KiHssSBwSfop742vOlA7oGFDidtNHIVJ+3oap9p5itQJFPKvHySdba8t00uaevCslTqU
	 5JxdIVec6giFvIMgTXVwNIzHsaFcbo84dXk253EcAUI++4ZufaaOrut7+Ylul8yEwrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hEkxSmM8;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC3C606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC3C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hEkxSmM8
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f398eed127so44992945ad.1
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 22:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661285; x=1798266085; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nddoAaDRiFfxTeh+GQ8yhYRc6g9MyQVBsFu1HPjBIt4=;
        b=hEkxSmM82DAfpxgwFCmt1nnvHzA0Wx/Geut3vCjzijDlK3WGnY82gUouRvwiNc/0X+
         ZiwunFQH+mDciiEvlr9Uimw+u3YBlztHhEbrX4hS7EBD1QiITW4Z0mMwqC9tPblrPWjv
         n3wb3RqT+fDQPeOgrr8fR8hMY/WB1xWi52UEKD8PsbH5TpA88CQTcAdelxPnnYyniGSg
         NIWKDhI43bVYiZNcN9guhPPAP1B0McpXF9cdWtP90S40Ex3w3d13mNv+y/1YXC2RtMOr
         P8wxNETiSem1CPYBeeP8Q/N0IRqVhCIzmBCFwhTw0FkkzJl3UDFTvVDRxLyhuWmZADXO
         zpxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661285; x=1798266085;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nddoAaDRiFfxTeh+GQ8yhYRc6g9MyQVBsFu1HPjBIt4=;
        b=uLiyJzbEW0bUTvQvWh0x4RhhYRf9vR0uLC8i/H95I711gN2qxfBl9TEK+TASFlizC+
         dkENU7eZMeVtvuQOf9DPj5PVq1/qFr7SHHVknoUvaMuVuq6JKUDhmC0mSOgwSovKSWQk
         u0y6+q4knYTbbjHJvY+tXweUfke2kfvcTII5oQHFfWZ7iB7Qy+/nV8vxJS/xPGtbys+6
         Uj+jDWy8oPfc4wmUCQNzkFLUDx1KDPn0pMKETL06ybz9VDlbJ3fybWk2H2YNh6Cd4ynb
         bjg3oWFcstYdHA0yNj4XEQ/TxwMO3cgdTKSQk2EAZ0xA2PiHwHHQ5pNY1mfSFrMMGlOp
         HGSg==
X-Forwarded-Encrypted: i=1; AL+hErGb4uWcnF2n5SqMRDQS4jmGa7/08ExsxK1S1hAo3vDQjrxstbkfO6pQi2g8wFW6Peg2ecBPazII1fg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1as8S+WS1kOeKSklDqCEO0AkLCukgcKednnO5FtMJmFPU+qIe
	WjamMMSJuX5zu9gMzGAwgM/FZO6F1225LJ5NX1W9guXtvMaqafOxE9rkZsH2sWhTueIFLy+c0J2
	vzJEGSl7qBkPaaRebSA==
X-Received: from plfu10.prod.google.com ([2002:a17:902:e5ca:b0:2f5:963e:e977])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d503:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f590d8ad89mr6495715ad.38.1797661285056;
 Fri, 18 Dec 2026 22:21:25 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:16 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=3241; i=rdbabiera@google.com;
 h=from:subject; bh=tHljeCPNMmHb+X62L3WYtjSGqVHBj6c4sOMb3FAt/3A=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlKKXmEzc+vfmIkemslXzfEyipt+SuKJyUn4BWyOnX
 MZcs/THHaUsDGJcDLJiiizcJZekT4XvdeCwKl4AM4eVCWQIAxenAExE6D8jw7SJi+RE7fcu+u+R
 UNTwd9kh9+Upc3Xia141+s5g47ljkMfwP0FK7HHpQ5tff9rcM0JFj5me99yh8Fl+T+2S/ZNFqj/ 1cQMA
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-9-rdbabiera@google.com>
Subject: [PATCH 0/7] usb: dwc3: Synopsys STAR 6887553 soft reset workaround
 for Google Tensor
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"

Synopsys STAR 6887553 ("Potential Type-C and PIPE Interface misbehavior
during Soft-Reset assertion") affects DWC_usb31 2.10a and earlier. A
core soft reset (DCTL.CSFTRST or USBCMD.HCRST) is asserted
asynchronously to the controller's pipe_pclk domain and can corrupt the
DisRxDetU3RxDet_ack output, causing it to assert toward the ComboPHY's
Type-C Assist (TCA) block while the PIPE power state is still P2 rather
than P3 or lower. This causes TCA mode switch failures.

To work around this, the ComboPHY MPLLA is forced off to stop pipe_pclk
before soft reset assertion, and released after assertion and the
controller's internal handshake. The controller also prevents USB3 PHY
suspend, and the TCA ss_rxdet_disable signal is overridden to 0 to mask
Type-C requests until reset completion.

These steps must be interleaved between the controller's own reset
writes, motivating the following requirements for the dwc3 glue:
- Hooks around USBCMD.HCRST in xhci_reset() and matching soft_reset_*
  ops around DCTL.CSFTRST in dwc3_core_soft_reset()
- API exports from the Google Tensor USB3 PHY helpers to override the
  MPLLA and ss_rxdet_disable signal

Merge strategies:
Patch 6 and Patch 7 should land in the same release, since Patch 6
enables the ss_rxdet_disable override in google_usb3_phy_init() that
Patch 7 releases.
1. The series is carried through usb-next, with Mathias's ACK on Patch 1
   and Vinod's ACK on Patch 6.
2. Vinod provides an immutable branch with Patch 6, and USB merges that
   branch to apply Patch 7 (with Mathias's ACK on Patch 1).

Testing done on Google Tensor hardware. Validated 800+ TCA transitions,
including power-on reset to no connect (PoR->NC) as well as no connect
to USB (NC->USB). The soft reset sequence was verified in both host and
device modes.

RD Babiera (2):
  phy: google: Add USB3 API for the STAR 6887553 DWC3 soft reset
    workaround
  usb: dwc3: google: Add STAR 6887553 soft reset workaround

Thinh Nguyen (5):
  usb: xhci: Add platform hooks around the host controller reset
  usb: dwc3: Add glue hooks around the core soft reset
  usb: dwc3: host: Forward the xhci reset hooks to the glue
  usb: dwc3: Split out and export dwc3_enable_usb3_susphy()
  usb: dwc3: gadget: Serialize SUSPHY in exit against the soft connect

 MAINTAINERS                        |   1 +
 drivers/phy/phy-google-usb.c       | 146 +++++++++++++++++++++++++++++
 drivers/usb/dwc3/Kconfig           |   1 +
 drivers/usb/dwc3/core.c            |  40 ++++++--
 drivers/usb/dwc3/core.h            |  28 ++++++
 drivers/usb/dwc3/dwc3-google.c     |  64 +++++++++++++
 drivers/usb/dwc3/gadget.c          |   5 +
 drivers/usb/dwc3/glue.h            |  10 ++
 drivers/usb/dwc3/host.c            |  23 +++++
 drivers/usb/host/xhci-plat.c       |  32 +++++++
 drivers/usb/host/xhci-plat.h       |   3 +
 drivers/usb/host/xhci.c            |   5 +
 drivers/usb/host/xhci.h            |  34 +++++++
 include/linux/phy/phy-google-usb.h |  38 ++++++++
 14 files changed, 424 insertions(+), 6 deletions(-)
 create mode 100644 include/linux/phy/phy-google-usb.h


base-commit: e6fe05cfad675ef3c025519e6e5981f7273c6afe
-- 
2.98.0.rc1.299.g237ac43ce3-goog

