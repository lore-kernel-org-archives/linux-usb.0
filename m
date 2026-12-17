Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508758;
	b=w2w61rzzKv2Phzx9bdtjPsn0fph7w58PN3iXKvN6DEYKqauyJDgXAWuKfYrXzdEanR1c
	 8pykMVpFY7GcbBYxi90msh2d3c+Wgtvwyq6L2nK+tXWSYf22VVm2pXR7CeNfyhuZXlUEw
	 FcTynHFjOgt+UkmSRBb1qhePFpNGO1jbX8h7enn2YQPAUYryBG/VhVrg/SDemODg7HkI9
	 LHwa8KTOr4txGkjlZo8aOToi8q5PP1o61APRSmuvf/d3qHAeM/G0siJTPWvGKo/fOEcpF
	 Sy7S0PdVxbinyQn0YVaHu5D5Z8hHSfZ3gp4RJeKe5A736/TEmtPda2uwsiK2Bq+Shbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5btgTy49wfn42HnDDxK+7sqYBywQ9ASbTl9AVl2xXjs=;
	b=FlvBPCErtWI5EYZPhWYfQbjyVPx1NlDyl1WKA6MW6hFHEzmWh2Gi/uD9OUx5Die4S/Fp
	 zwRs7+FM4E3ST6ywNSaCWCDtw1J2dCZiIHEbxBbno3dghc4UsbjbEKB+Tog+vKISmQbkW
	 y9+XASMruZ7fgQ92Juw4LPEttDCjVjN38QJbaX2HifhTvjDUAqNE3bmTU791fgc50YHK/
	 QueDAVhJNHpzslGm3YTFeNA8CTtq9OY4qPjrs3XdtDajRmXpKhHBuIhV0Wf1woVxNLej/
	 Cc9tDej0P1J3hrj9zaFmu+wKYIgh055Olc/3gZ6I3+HNL4wWUVfUgJxJ090J9aG0AAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeQepAXJ;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284BF606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 284BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeQepAXJ
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c9138f7edso76041085a.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 03:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508757; x=1798113557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5btgTy49wfn42HnDDxK+7sqYBywQ9ASbTl9AVl2xXjs=;
        b=FeQepAXJKJTmaIKZDYBjsoEUaNP2VtXAOrN8lj/34P0ham6Us+opqHV1ytqwFXVIoG
         b5Zg8GpkVkeIeAldE3Xj3uHs3r6u+CgURkMU0Am4GvRktHQ3ekPeGnKfebloZOZRV26A
         nybfV9i3I6h4YHlEQYPR7pnBiZnl3HUhZu+0llOfSPjPpmVyX3lkCXa/2N9RDXfr/rpW
         sa+RbGx5hD5f0ZCEYEPpfsBPCUul/FPn8ml5R82OElGfuZ63nW+bZTeSQiflQKgUFeEa
         cT6HA+4X3uJEPVhrsxRAReiPIOFJNeZFworDZPWJoG+K4K242S6Y5T0xrWyWGVzud6C0
         y4nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508757; x=1798113557;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5btgTy49wfn42HnDDxK+7sqYBywQ9ASbTl9AVl2xXjs=;
        b=rwfXlomNtNYT8kqwJfSAZrgN7BBs4UXwzQvqm9GmIOZ614uGVD0+gypceQh4kKugXg
         qS5qLxMiav+sXVfUSbFpkvl29o4bg8fbyrF12Uh2o0D1FLs/LGyD7z12+6uZXlJFwpja
         7axqkDoP7Cz1vTx/d0WAn82gtRQgMlT9SLO7kYOoeaXbEh5quHzUEOCVF+60myf2KA1i
         N39oSLBXj6MHDwULCJfDBfPw+CFi28KumNMn3Wg04n3uza9XZAVOPdnemqcXkfgVc4QY
         7V1aCRWIyB5Ibt3jgzo40gRN2GuCRKHB4adrjzWmisuSzLKvBTGUDQPfPW/tk9XrBcqz
         ey/g==
X-Forwarded-Encrypted: i=1; AL+hErGngYm6N95HVWyOmpYLKqitPSYBxEqb6f7bTcM9yXDBlg+fjZ20MUvMGVJZfY2sbPSzozfHMm0pl6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5d0RKRbU8NhbPSzt8/5WvUaFvj0oH6c50aQrabkpHQvmZiqTZ
	WVti7LDQuRZGkxIx/kzAYtv4WKpwCvpg1wJAS4EYZIwyjwnAm/G/bFE5xZrmxZnO
X-Gm-Gg: AZFdTZctmGrg9uAti/engJr0JnFfiKLcGmWLP5tHyp/e/a2zJtH4DRseKo3sA4ZMS2U
	QWICmFiutKwVLaazWTyKxqe/7ONMYk0KPq8WUmpTJNox+UIbVGRS7wtXln8o4zqOCRV/W8yZIcf
	+0h9ABre8z+pnoXt5KiI4bnRtnhqDoRQPLMnQ+/sYH5WKS+uK+uMMAQLf9KZAKlhblQ0smCcovN
	8FiAWD0aYquZJkchaaImWKySmXTeP/aJTGVU0Bo99EylzUXRpy0BNk4JIuxslpoDsyePu0jMgn7
	YufdKHDpNY7sHVjDFkM7HzIMCWMaTx8fgh3LwqAYImdgXhAeEJINKCx+pMZkGJGSIYDSU/kNIx9
	SF7GJmYAMOnoqKrUoUAD4sFCQRyVVsrtvRibooUO76TzXaJpegABBhCMbN/zGE1ac/nu0cw8j+M
	42MOM7/c6BVrFBf5q5gwx300OsaNLM8sxjreGMu0HI1XdUD8qGZpFKckTZgRt2xzxhE+qXxcV4v
	bql1aNfC4/CjyWr44/xQep0FOvglqE31P/7xye7vzVgun87+Up0XfABsxzl+c8En84ah4uAU2jg
	nS6/FeLjCdsm7Tyh4GbzHPUdau91R+FtxfREBo11RRjBelxgmHgnE4WHf3jmXOl7oDEdgIl0ggU
	8L9M5Qh4I+xnz89HjgORFXbfsG175xQ==
X-Received: by 2002:a05:620a:40cd:b0:944:192:85ef with SMTP id af79cd13be357-94f10f576cdmr275682885a.22.1797508757077;
        Thu, 17 Dec 2026 03:59:17 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3fafsm42699356d6.13.2026.12.17.03.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:59:16 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
Date: Thu, 17 Dec 2026 16:58:26 +0500
Message-ID: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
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

On a Xiaomi Pad 6, TCPM can wait for VBUS instead of powering a USB-C
hub. Before CC debounce completes, the PM8150B can report zero in
SNK_STATUS, which the driver interprets as default Rp.

CC_ATTACHED can also stay set on unplug. While debounce is incomplete,
check the PMIC's attach state and report open only if it indicates a
disconnect. Otherwise return -EBUSY so TCPM keeps its last CC reading.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
Changes since v1:
- Check TYPEC_ATTACH_DETACH_STATE instead of always reporting open
  when CC_ATTACHED is set and TYPEC_DEBOUNCE_DONE is clear.

I tried handling or-rid-detect-change. With no cable attached it
fired about every 35 ms. Masking state machine changes stopped that,
but TCPM got stuck in SNK_DEBOUNCED on both attempts with the hub.
The PMIC reported debounce done with SNK_STATUS zero about 130 ms
before the PMIC reported Rd on cc-state-change. I kept the existing
IRQs.

I tested this with the Hard Reset and wakeup series on the Xiaomi
Pad 6. The hub worked at boot and on three replugs covering both
orientations. On all four unplugs, register 0x1509 read 0x01 and
TCPM detached. After a sink-initiated Hard Reset, VBUS returned
after 0.85 s and the tablet negotiated 9 V at 2 A. None of these
tests took the new -EBUSY path.

v1: https://lore.kernel.org/r/20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c |   13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3e7e56..ea2376e68154 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -388,6 +388,19 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 	if (!attached)
 		goto done;
 
+	if (!(misc & TYPEC_DEBOUNCE_DONE)) {
+		/* CC_ATTACHED can still be set after unplug. */
+		ret = regmap_read(pmic_typec_port->regmap,
+				  pmic_typec_port->base + TYPEC_STATE_MACHINE_STATUS_REG,
+				  &val);
+		if (ret)
+			return ret;
+		if (val & TYPEC_ATTACH_DETACH_STATE)
+			return -EBUSY;
+
+		goto done;
+	}
+
 	if (misc & SNK_SRC_MODE) {
 		ret = regmap_read(pmic_typec_port->regmap,
 				  pmic_typec_port->base + TYPEC_SRC_STATUS_REG,
