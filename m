Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074388;
	b=QU40sFfnPFX3eniQjRF79KIWVdqvYoeyE0eHHgflT7TrTf0mLC2jvP8csOojAU1m+aIJ
	 E65S5Va4VcBKUMacLADuwGiBLEQZ0tnkb9tNSNfoonWyP35Zkxs9q2Zh16ehgu1uVMTn/
	 eojFwc2W5baQqprVcQmwBlqPc3JPtyQGbvW/OMc28dVp94n9w5JEPpIunA6eQrqNLMNG/
	 9wYqBg48FWZq7EsvWPy9HMZEnoI9UeNLTlWaR3SNoDSOJGC+koh5ItE65S5PURyLaUNuV
	 mKNC6+4x2Z/ASsQ4faVC9+Mf04RTyco04U21LOvuXfBZf93qSGXZkDhTcxV2M9CloLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:Date:Subject:To:Cc;
	bh=WQrENJ4OTvPgr/FHorRT71AlCxDbDwZVPpYqwmZEq74=;
	b=yzBUxTRAvGU6TrADp2KBEkzP8HG/GRFcHIX++CBUqLoPmw3YYMpt3sgby2vPlfeV7GGZ
	 dfFChRBLvotPJScvrdeMCBo02Zet8EQN5U4ecM+Ol7mLIiRNOt2q6nZEd481VGL0GwJXO
	 Sw6+KG9s0oDF16Y/2AcsRxdGhEe4g6wUrNwY3xRER+/x35VW2MraB3/9/x6xT193M0FQl
	 7ZJPrAVdUHEK856V919Xogwd1d3F/Dumamf6tOFbB0m0UKiFeWeegt63kUCHClEBU2L9F
	 62O9Z0R2gRhu4UF/VDeQwirLWfcPx1kDl7G0vivjspJ3A0apMvK3IaJ4Toj3dvy+DBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwBMmF76;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F115A606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F115A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwBMmF76
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so100240a12.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074387; x=1797679187; darn=vger.kernel.org;
        h=cc:to:subject:date:from:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQrENJ4OTvPgr/FHorRT71AlCxDbDwZVPpYqwmZEq74=;
        b=LwBMmF76p6pcSxmjwk+xVvDFOMq92OQ6sYM5IH15s4yyoX1IGAqTBejj6NhU57uzMr
         3Da4npfdZgh8jdLndmImyWsBGEJMir5VGrqkdCGOPod9EhGGuRylRQfOPmlIApBfhjnn
         jEZRPMwnVJ6Mc26zb9sI8AFUzBwkivtMECkoauIxW8ILPKt+X01G0HPHtpm2XsxvGmqE
         qDm7pZQODdjp3lypg1MuPvhA4T3+f8YszTIz8Oaw2VVJFrSijgHEUgmI22x450NZhhmq
         fvW+JLNYZG29/scyMrY+JjrH03V2ExKnf2JnbsjAO5isij51W422iICqvz1//pLpU/rt
         PDxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074387; x=1797679187;
        h=cc:to:subject:date:from:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQrENJ4OTvPgr/FHorRT71AlCxDbDwZVPpYqwmZEq74=;
        b=yhoSyZV0hvHVsuFR9chAcAiJUtxzXANReJL/upKe+sC0F1J5cY+4EY5YdgJGya4E3t
         BpoBHn420fBe4z5Anund88RrzsgV6OD/DBtmhdOJZlne6k4c5x/OagfuOEUDsTKbgLD9
         XC+pyVtgjnBYlv5ajPimLWsrvTpAuXmP5YxEgLJMVRVrBhzzhw+rf4tsSnAzXL+hCblx
         NdcDjundhp1oq3dwd6UxIWgSmEGO6TTfF8ZiYU8Q9are48Ni7F062HmgK8qd4cBcsHc7
         fL3JQ4wKmUDZcAs2iku2slNOfPpIUcuBXAUbmNLne06SoMhNLo2+7zqL3NB5fdWWgOZT
         RJyg==
X-Forwarded-Encrypted: i=1; AL+hErEat0K3qHqMkMMjj1qadArZxzD+wOETPNB8ihucpDSHJ0dENj3DhFTyzyHfquWjmRwFlaJn5XyS/os=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IkwQMy/hHUAug/5dlOVQ3rEAz+YN2jbmEdkkUdofDUk3MyI4E
	UTusoDQiGUeMwoWJt89H72izuOGp7E9MEecukbCp6sHRxPv80m8ZtWiB
X-Gm-Gg: AZFdTZfncQHqT2Kv/enxmeYAEFTL167Te0Bq2l9dLJQChApI3rPRf/8BhW8nn+pnTNr
	u8Y5iCfyLCSQnebcTTxtdg4dRFSBv5boq/5WTM5G5THdEk0VIuOblcCXtt6L7igCUCgB5AAJZN3
	kUMGtDRvndabhHFGc/eZ2BIGpv+KKnIqc1yQQztQt9d/aOXc/RRE94M0/Y/dMHt87dYO7O2bwGx
	BRolMBsiGjGd0khj9ZzFrJxKtU6Wzw+R2U3gVFjnk/sLsTVDPPpy6UlhbmJVEThQXs36R5RtjOf
	LDkiCcGcoWM4umjW0e2qXJqzLJTIAWIX32egJCOa/2rYkh9f3K+pXSQOKZKt274DukOXTqhonG5
	/m1PZkuhfdms0xDWynnVFsVfJyj3h+0SFCDbN1bcYFULD+UHgl9KaytFr0oPeE+9STCoE+VTBJ8
	UDeVt/dbl9cLxqdHI5Yv4hTmQ8Bs8wCrSGqvsNm9WTHq1ct/ndkXhKX+/vuQqjoKc0mJ5H6vs8j
	jwgsP3OiLn4TMCMk2Tj68bihxW6l3vKPoaPU4WjLTqfReaxdjciel/F7JP76twrbTH9Ir2izO9E
	9adn6VmtLDQic9WSf3Uj0Z08A9siphAK0nnojAhYjA6ZzyZGjOVpL2Vw6OTWoBlDbXY6Nz0eqIE
	pAEIz
X-Received: by 2002:a05:6a20:e211:b0:41d:a81b:11a5 with SMTP id adf61e73a8af0-422f445171fmr991890637.52.1797074387029;
        Sat, 12 Dec 2026 03:19:47 -0800 (PST)
Received: from [127.0.0.1] ([178.95.1.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195be3b29sm3373210a12.3.2026.12.12.03.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:19:46 -0800 (PST)
Message-ID: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Sat, 12 Dec 2026 16:19:28 +0500
Subject: [PATCH v2 0/4] usb: typec: qcom-pmic-typec: fix Hard Reset recovery, support wakeup
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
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
resume with the power key. With 4/4 only (that build also carried
Neil's v3, which does not touch this path), TCPM sees the attach. The
adapter stays silent, two "Hard Resets" go out, the adapter never cycles
VBUS, and the port stays at 5V. With 1-4, the first Hard Reset cycles
VBUS and the port is at 9V 1.65 s after resume. With wakeup enabled, the
plug wakes the system and gets 9V right away.

The series is independent of Neil's "qcom-pmic-typec fixes" v3, which
handles the charger-attached-at-boot case by detaching on probe. It
applies on its own and was also tested together with it.

Based on next-20261210. Tested on a 7.3.8 based kernel (with and without
Neil's v3) on a Xiaomi Pad 6, with an Apple 30W adapter (fixed PDOs
5/9/15/20V), both directly and through a USB-C hub with PD pass-through:
- boot with the adapter attached;
- replug while awake;
- hub attach and detach;
- plug during suspend, with wakeup enabled and with it disabled.

Not tested: the source role, and PD sources other than these two. A
source-initiated Hard Reset (the adapter timing out on a late Request)
happened once during testing and recovered to 9V.

Changes in v2 (from the Sashiko review of v1):
- 3/4: reset the PHY only when RX goes from off to on, not on every
  set_pd_rx(true): TCPM also enables RX within a live session, e.g.
  after accepting a Soft_Reset. Keep the PD PHY interrupts disabled and
  reset_work flushed across the reset, and hand the RX buffer back
  before the interrupts are re-enabled. Retitled.
- 4/4: flush the CC debounce work before resyncing TCPM on resume, as
  get_cc() returns -EBUSY while it runs and TCPM drops the event. Hold
  the wakeup event for 5 s instead of 0, so CC debounce and contract
  negotiation complete under autosleep. Suspend and resume moved into
  port_suspend()/port_resume() of the port backend.
- Re-tested on the Xiaomi Pad 6: replug, hub attach/detach, plug during
  suspend with wakeup enabled (wakes, 9V) and disabled (resync, one Hard
  Reset, 9V 0.16 s after VBUS returns).

Link to v1: https://lore.kernel.org/r/cover.1796979655.git.vladislav.poplavskiy2004@gmail.com

Vladislav Poplavskiy (4):
  usb: typec: qcom-pmic-typec: keep the sink attached across a Hard
    Reset
  usb: typec: qcom-pmic-typec: pdphy: send Hard Reset as Hard Reset
  usb: typec: qcom-pmic-typec: pdphy: reset the PHY for each PD session
  usb: typec: qcom-pmic-typec: support wakeup on attach and detach

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 25 +++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h |  2 +
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 57 +++++++++++++--
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 69 ++++++++++++++++++-
 4 files changed, 145 insertions(+), 8 deletions(-)
