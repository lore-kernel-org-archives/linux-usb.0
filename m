Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074411;
	b=KWg1mJCydLJTgWAm5llcJJ9g4vxxmsTpIaCdPKYwUOvXiGhOwjvmKanX+gJgj7QNBcSY
	 QHTI77Yold0ckTgxSOrmBCo4TbCROxzEATWnz+HgAUKMHRPL1nAKA+M2cG7QH0AVgtpdA
	 99xKZsJETl7SXaYxrWW2HnZVJg5CkcinCuTlBLikifsrBniS+YSggefUW3atZhkvZH+tL
	 Ko+zPXI3nQmL0FBFbysJojEF0i+4/wjlNkWeYJhNVSuaIm0gtDSFtK7tewmkPKci6r2HE
	 5Q2cpteZh4tPJt7IHkUuu4nuD3p+tm5Sn+YKnwtqgbhsnXSsWui3hrwt2rEwpEMrMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=9HZ8ecpnKUxOQ5hVtbxhklYu3aXhqqb9GRQpcOCe7Cs=;
	b=gjycoThpNtxTMmWpkJ7QE8xPDp8aq2Fm2AJK/G75mCFJgYXF6O+VZzv5B3nIMsi5IdCZ
	 Cvv0k4tcYowOiXeUiKr3LJhHrFX1Lk19TeTufGPNEYtknKca+bVcPeUWRWuTx6iP22Mlc
	 JO3HLaXLh1nK8j/OBmub7Zf9WgLL0zRJDYCz7scSWrKDmLGjSbuIEURTlBoKbf2/hx2D7
	 rw/M/BPaAR6urTKKubrZK0LrVn5hajwwlfGcEN1IBYZdA5WZoJbSsBJFvCd8Omi4WGNp3
	 aes6BVr8mt33B6YdjKkjFUHnmUL3tv3Xn7HpsUR2WMrnslKPCPia5Iy+8BB7rEtnhOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrEo2Z3U;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2AB606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F2AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrEo2Z3U
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso850469a91.2
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074411; x=1797679211; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9HZ8ecpnKUxOQ5hVtbxhklYu3aXhqqb9GRQpcOCe7Cs=;
        b=YrEo2Z3U5urYYmeTj0J8dl2iGw0jAKm0bTWVEqQk5XMmC33JkgztcsAufrW0GObIoY
         omEa9bM0dqtS/Mh4mu9cc1WPiPS6k2+9pl1cu7AqopwUDyl5hDD9iisxHZH8KfmBGACg
         tgx/8rCNBTtpHeZnH/MnZGsS1IbUgGc28mX97XQrptyci/xq+EcOEb1V7TQk2hPVwj8N
         32jl/ns9YW8JpNKk3u0Kq75HbL2eiLDr9az4AOsO2HkQFY3lZUIkPnMDAN92X8L+ar9g
         ImLFpSpQxtZ9sgA+k4pA4aTWJCBTsq55C5XpWsfAX7QaWHTC8o3nxVsdtRd7pEmXkGZ9
         BvqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074411; x=1797679211;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9HZ8ecpnKUxOQ5hVtbxhklYu3aXhqqb9GRQpcOCe7Cs=;
        b=PbfKzKCjByMMjdN/vynk/9GSAoA23BwNlOD9i0Qn31wU48Nw8MowKYgVJ6Cuv1TG6V
         M2vMVU7Z71fPePMzJ8UMZ2hZ4CUWOGnVkqbECndDudUaqwFzKCWT5XnCMqS6t2PA9L5j
         5lZaV9MjpYmr90wfKBOhROXbU9u1ylwZmVfU0zSsSmxoG0dJnYqyv/ivZL/qBj/+Lavr
         3bgGEEpVzOMP5KIQ9+EFlM/Ld6P6muWIgsMEfD3vmW8XWLzEpYMatQPUCNWj2A0figE2
         iQRgfi3r9WJMQ59mJjLMZkKxxpxWWM3dCIMXClxuCE2XtEnBQxqd+s85ODzpX8MsHNcV
         TZFw==
X-Forwarded-Encrypted: i=1; AL+hErEy4wE1bDq8JsEkmPgnJV2n8P9uPv/6lxzPtgqIUpo9MYt4UBQJ0DCSROvD2RwjA2gWkUI+AJyXj7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtfipySkL4jTfSKNJlZdxkhJiOCVXbZ0Kn34sS7wtWGCmS8e/G
	mfWJUuhfBk2k1aMEjICWOox346/l2BZ3qDL9AuZ7EhWKfmcb7WgDTbIx
X-Gm-Gg: AZFdTZeCpzUbcPu/SaFIwrvkHgDb7OVWv1cM/H1DquekBdbASVU0vOwpoEWHAQUi4ue
	NfmiaAyz8TRCVoGUMtx4P34TineoIsymw/fajbyhVB6Rrb5wIPrqCsDNl7hTLnSt8z8OCG5Lru6
	xVUe0WLzW8RgUXhF+WVCoGxWGqBumfcBypxoiHp24o1uMwqjlDlEYz294J3rNfhrrLJoOWPYPjL
	OrAJxvol7WQ4d1dDPAbA7DCrbaJu2E2W+5lvB61BCSEDQEbHzDZYqf03xo6jqRnpxBRaZmOyqAr
	nFC8EYzWeULQJK/dQQouHiOzVplfZHW49E/x80gHjeR40b3CpjoviqgWqi9+UXSaWZbdcAGnf3z
	Uzuj5I6msQFWa1JPKdeGyjFRRLBJ/qEhfp98RLT0U2+Zifza4F7Xaen6n5s/YyF16ENV1A+1nKZ
	cmz0CEUxG33ked/nQGcSHAZ+pcq0tNPDYOLPlj1h3jTtAJ23PghrGRnCJ9jInc/1vfMBjNSVTZ3
	nnoI6B5NSNDb46bMMrUiK7RJ4+H3P3/VYKqzDLCHVNNpIukRbEVP6wlEAZCXRUUEWEuBigI0we8
	Wogo6MhLBuxUrNZ012RY1Jj/cZfvou23VvIgr+oidR8wdhXeA0cvPJhv9Cs=
X-Received: by 2002:a17:90b:384e:b0:3b5:35eb:5ea4 with SMTP id 98e67ed59e1d1-3b8ea025ba0mr385598a91.55.1797074410545;
        Sat, 12 Dec 2026 03:20:10 -0800 (PST)
Received: from [127.0.0.1] ([178.95.1.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm8141140a91.0.2026.12.12.03.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:20:10 -0800 (PST)
Message-ID: <58ccc345f46ca77b3fb875dcc3e83833b9cf63b0.1796989190.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Sat, 12 Dec 2026 16:19:29 +0500
Subject: [PATCH v2 1/4] usb: typec: qcom-pmic-typec: keep the sink attached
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
