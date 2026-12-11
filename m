Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980027;
	b=HhrQcOeKQb6ZHhhsO+gaFZjbFEzKeiOapsy+mxARK/8zVkfg+ljnHDmBaV/7qxAiEb6L
	 OuMOk4RTU3XevQ/JuKNHJDXewgAlVc9mEQxCz9wIZ+e5X0SqUYVoNPq0G9u/gY0XnmFMG
	 lGaAagbiJE1jODByGTyBKOT038zVjSuewnILfPYBypd3sRtGS5qHoc+pu+qqVfkVyq2LP
	 5GwLlYFwaL2Cz/fleRjf8X13EYMhin/dOMtFeGdgseOvapf6eKcys1WPZRbMoSluEVtlT
	 /WrkckNl4F5GiH6L1jjCnYRaGA7z3F38MeFHeE33bJMpKe282bhohCGtq8u9jdcwNJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=9HZ8ecpnKUxOQ5hVtbxhklYu3aXhqqb9GRQpcOCe7Cs=;
	b=tycovTNmEk/TJbcnGTMIsy9Xiz6nWVRCmZed6lEvSxL0Q53lI66E0LTzqZxP2Voovj7U
	 UdWI8DSkmX9UKX12GvYWkkH7Ou3b/BS6rrAU7qNtt0BnfwFphxQepx5LOQN4/EUrp5RXc
	 nqrtt2s4EFJdGZzlwAEr2rSApeBWllM9d0HMZlrysuCEWOlVezAPMcW1M6o1Z1Kd0TJJi
	 AZhVUKrKs0FV71rotbp6ani28jWSjP2vDxkXM+cWjaxdLz2HQz7XedGQvm7nQfHBytLY5
	 qnQBGnai2KIqLkNgc5bEJmNMUND46mX4IrvCCBEEGAmkwCNCGv7zegsAwlldemsSerg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+YBn5At;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08167606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08167606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+YBn5At
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so122304266b.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980025; x=1797584825; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9HZ8ecpnKUxOQ5hVtbxhklYu3aXhqqb9GRQpcOCe7Cs=;
        b=K+YBn5AtMOu1DiRxShGeWzWYXv1Hr1iyJKLG21mo3gV8eBC1BTGLHr9YiZfci5B3Rv
         5tfU2CXsWiIpbleH+Hso/E/aO8k6Ccqbm6k2t3UmDCbXIWnFlL9IbBcpJAUorD+U+Gdu
         FWfqOA8hukG8acMEOPDOQEw1j+e51rRQ7bt+M6BIfQ2ntPGGe4k13KyyZ4dtQglcNp1v
         aF5KdjMiq2jGrvtIftyUMMzvFwk2b4mlCm1mTL/F+LNHy+96Nnok3V9k/2wluAOezsIt
         3UEejNXHhUDt00KxxeODUDdo0cOUtvUnYjQvqPPduUnbjzIZo6cTJFCavCslRCqoClJX
         qhVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980025; x=1797584825;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9HZ8ecpnKUxOQ5hVtbxhklYu3aXhqqb9GRQpcOCe7Cs=;
        b=RY5CnYU2OCuxTDngDC40vCEP5u2wbiAPg2Kp+5ZDBxrE1Ze5vR+nKPiA+Rs+rTldej
         +MBpex4yOBOnXgMnkfpXsPUN6EM5N1Vh/faMLq6XZFWjCByli/4W/qg2BcQ2qac+ZzmH
         Wds0zctsmNI+hI/NldpP5sue2o+NnTfAa6x0MoCS99rGpyIHYI7XcCBoUYGApwDsduzR
         kzMkn2HZQobfF4YgBag0zDn2pCiUkevLUfMwiREB84QiWBFicKcTb4t1PZGoqtUspE4q
         UONeIhZl5NRqdsGpOwqoo3HSd9l6L/SoABryDzye91ovQ8rkjJIQVS+65sOIeXlFoAgF
         MGBw==
X-Forwarded-Encrypted: i=1; AL+hErE8OrRDZPIZpXdsXcXFjhWXdxZiIUios0KgA64zA9tdC49mDG77Ssims+AHLkMMt2vuloCxnjIp8wU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZGz2PrAR4aT0yOjYkz9qTl9mLt21H6Id9wIxnv6EBgdknjadf
	OFnoBDICT9xNbyEkKyR1BULOcGoi4ApYuMWE1U0z2IL6BoORsnZMq5OL
X-Gm-Gg: AZFdTZfUwlRtbs9I2EkRciltIZtXdYbyBQnvtQxBd/icnWHsQxHJSlxKSm7uyKY/XvO
	RMp743wjkuLnZjjzU4iS4GvTXajZjalDTakXfbWTpXziBq5vxp4M+N89eeTPDWZLvU5itZIgkfH
	kvW6MXAzyplfg5ABtQQCuhMAGoJh07nOnm5BoC3rUhpcoffrtY1Er7q2FQXe5p+CHlwSyxxrrmy
	H+Gen+lTb3noPxuRSWpfbnjFv+xFj2Jrn1j10OUyRP1gQDO11b8qdWRYdWDwcRiKCqClkUkwHRe
	X21EMqTCd+y7NrxpAzrvXt0b+EIytvZrDN4FJ9ZtfPl5EThG66RJZCdXb158uv5HQKq40UlZB2U
	s23D4dwqi8v7Z5rurtQkWorY/ePU+EERzDpdKrw+mxA66kr//wMHMzts7zwBmp1Deev353I1sfn
	Pmh5unfoyFtaQ4DdvnNFgVuF0FS0+WX33Q5n7TEjPIan9UWArrmxR+m++yk0L/IUktM3dgv3y5f
	AHx3lfI15Vg5oRhzNr7Q7Fai8M+f4V7Cvzur9alnehsGcrMrdxe0/KauNsz+4CvMU0NiQtTgl5x
	3PutEQCCKBUMzL4qeKbMUTb7YsNCoCKJ9MGCtMpZlh/Uj2E8QYkGC2TEZyQ6
X-Received: by 2002:a17:907:9487:b0:c46:8063:220c with SMTP id a640c23a62f3a-c55d11317e1mr138667866b.11.1796980025245;
        Fri, 11 Dec 2026 01:07:05 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm58842966b.13.2026.12.11.01.07.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:07:04 -0800 (PST)
Message-ID: <58ccc345f46ca77b3fb875dcc3e83833b9cf63b0.1796979655.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Fri, 11 Dec 2026 09:00:45 +0000
Subject: [PATCH 1/4] usb: typec: qcom-pmic-typec: keep the sink attached
 across a Hard Reset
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

A source answers a Hard Reset by taking VBUS down to vSafe0V and back
while staying attached. The Type-C block leaves the attached sink state
when VBUS goes away, so TCPM sees CC open in SNK_HARD_RESET_WAIT_VBUS,
moves to SNK_UNATTACHED and starts over with a cleared Hard Reset
counter. With a source that ignores the sink's messages after the reset
this never ends: VBUS cycles every 1.5 seconds.

Set EXIT_SNK_BASED_ON_CC, so the block leaves the sink state on a CC
detach only. The downstream driver sets it for the duration of a Hard
Reset. TCPM tracks VBUS itself through the vbus-change interrupt and
already handles VBUS loss in the other sink states, and an unplug still
opens CC first.

Seen on a Xiaomi Pad 6 (PM8150B) with an Apple 30W USB-C adapter, once
Hard Reset is actually sent as such.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3..97eb452 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -670,8 +670,14 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 	if (ret)
 		goto done;
 
-	/* Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms */
-	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC;
+	/*
+	 * Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms.
+	 * Leave the attached sink state on CC detach only: a source drops
+	 * VBUS to vSafe0V during a Hard Reset without detaching, and TCPM
+	 * tracks VBUS through the vbus-change interrupt.
+	 */
+	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC |
+	       EXIT_SNK_BASED_ON_CC;
 	ret = regmap_update_bits(pmic_typec_port->regmap,
 				 pmic_typec_port->base + TYPEC_EXIT_STATE_CFG_REG,
 				 mask, mask);
-- 
2.56.1
