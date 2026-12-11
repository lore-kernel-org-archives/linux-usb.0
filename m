Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980040;
	b=ypZCRSm/A3DpNeOYjyxdBET98zKw3ypOhxsvFnUhv734WKwaBjKtEDxZQiaJ0RQVGFK+
	 ENXsf9839AgHXthseAHRfvvLt3GzBRvt4iT7+GFyTPh49aIxp0f37Wg7rsdlqFQFEAzbr
	 0watMWuhunETtiFElEoEaCxqafublj9rAe1W4SLK3YWNvKfyeAHO8jldbF0EqjyVc51bt
	 hXhdlcvp0S4LrYjZmzX4xxtUjKmmooJ4emA6TfnxGDU+fK53nzSnLQccFfknu23t3TZ52
	 3i3wEphmIFMhnK21AUysSM8BPPPuJdZhN6EIh/vz0BJouWj2rie7vGHUH/xrRLIOo5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=CO2DhCvAzSheA6SvpxFXatNnJ0rxyUn3VTUKkYn1VQQ=;
	b=lCamcIErRSiCMgSXxS7xPZHHyp4ojKw964tb7seXAMWx3G7u15/AkQS9lZKSC8SufEC/
	 0m9CFm/bwSRtWmYvZuwwKF3DoQ1MoBUj2xaafe+E/ag4OzWmk3HvxFsoR6i5SrO6gt243
	 wjAqqX1nwzMsJPLh7nyFtdqZDiM4jeKfr9mQc+fThEqMXtld+R+Zi2MfVzXhE3w6Jn8v+
	 IInUzUigWibQ8TkQthI5zLegVJDHHEP+WV4o40Sk0pa2F/TE1t7qJ08Xom6uPz2naNVT/
	 Gor/tBBOBkl/DSCpmJ6mszKYmth7iVvoX1TByV5B8isp5ZixfMt+VgGHcO8H/7UtfTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1tliL6x;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDB9606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCDB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1tliL6x
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso727972a12.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980038; x=1797584838; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CO2DhCvAzSheA6SvpxFXatNnJ0rxyUn3VTUKkYn1VQQ=;
        b=Y1tliL6xRiu/CUeB9sGkNrxko5l3RstTSaelTMy2KvlekiyYPBhV/9REbs5p7BkIyK
         kP7tqSEtqbZzmM9RphpbrVrtnsyhnZKvwWGTohEYkgyYvFujlVlGQwGY0uzw8Cuy/Otg
         /hiCvWVvuqbwBCexvQZGM4GatzyOMRGpWpr6s66Hhh/RpPJ9PGeaM6mt2VqchZ1jp0uB
         02BcGKy+wtY7k1WsPT7PoKhW9HL9A6xm+4Oc+mMRyizyrYX16gKfcRyXNTbb5VYpJsPI
         cGByCgnwSW787HVSdJFtUYByUWVh4GfYQxbdem8rc3LJnQh32AljEyiiBy7mr5m7ZmOo
         0BfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980038; x=1797584838;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CO2DhCvAzSheA6SvpxFXatNnJ0rxyUn3VTUKkYn1VQQ=;
        b=X2cWvdDjB8IJo8V916gMU/oPWQQ7jfec1/Z+LcrpDLFMHYgPamn3/Pgid9zK9RNM6E
         rOlzc0JjQhxHjNSzS/3yROJr2wfgMdqlGvIgo5TA1RCIbttzjuqiso60jPrXgJNdLHyf
         jRSmvi+JrKyKcWx/8hj73Md6Z3n9g+0yIxbx/mLef+8PenJTuN7BgXBt7J4qOLM6Jdwo
         HOdEoyarsbvRPqHvjssUZTmWbT9pZHCNjuYlFnJWhTrz4sWRW8TETmr3cgcXEIXBBJd2
         pnGt5XDlzYH2jEZVUuUavnrjqbEiMrOs6CoUS0SbBGfERYzgb/hq1ozpksexICluZ+xr
         WvjA==
X-Forwarded-Encrypted: i=1; AL+hErGbvKTV+OeBGoJ+OqtUOA3Ovl4VrM8BS7utsgCsrx87P7N+vPzGAg3BL0P3yHLhL2a+xSHAKFHasGQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z96BrQzvDfrizAwKIv8R4GQjoJO6PgPdKEZdGuf9Gv9leIw3j3n
	arl2Lx/9Hd3V9qR2dLS6Lmr7+Dw7GKw7dR8tgW8aFY2DhoL+oTN3BSBn
X-Gm-Gg: AZFdTZearpsHUkUPt5P1DmQEyNHcXEoe26a9lyI29mnmB5xa02Km13NAPqVI8rS7GW+
	6srN5HaIvCqTeQPIQL9B1xSN8uTEIww86gfBBDC2HMvJvxCpn32OjkzS8CTEJLm21BEoKe+9X+S
	QBlff7LwhOgOLaHqqExpqju8uXLbrs2eFRftGeMRfID1UXRx5gy0djpWLM85Q3FNWWjnEDRzwmW
	tBEcjnsObL1gdbxYzOrNVLozWFeE6IxSLAbNE01aScFUMrvDsBvoQG5CO1g18LIoKtlHNc+EJMB
	AV1/LE12f7ypX7rN7l+KymaymC9UoytXGCBFN636OVNt3fBw8+GC+U/1ZXyYr8T4EKM4jLGBiM0
	uv/w9tUsrzOVy92/4JUBxGzNEWBMIA8sbQ9kW3SW+8BYAqM4E/p5KvG1/ib75V6snRNdsfClVop
	HjaZLCusPpVDivURnc3xVkHeOBw6GT2xMZsQ8BtldcZmxPy9TMMHxtL+ONIRZCQaxsbeqTJ9AaQ
	oqJVDb3QrpbJCABo0P9hJc3RNlqpUr4ylt9lUFBVDKXkUatIYLWZrkfFR9P6EwtyjC9M5SswGkE
	4WmF1ZxDXs2QPl8STa219u34FAoZ4a36eKfwm6H17yKuUvMMU6ZP2AC6xTdS
X-Received: by 2002:a17:907:7296:b0:c55:7294:38b3 with SMTP id a640c23a62f3a-c55d7b24226mr74342466b.4.1796980038020;
        Fri, 11 Dec 2026 01:07:18 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc2d73sm59555366b.68.2026.12.11.01.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:07:17 -0800 (PST)
Message-ID: <ccc3b6d43516c50e61cb8bbe8bd2a0f1e860a2ac.1796979655.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Fri, 11 Dec 2026 09:00:45 +0000
Subject: [PATCH 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY when
 enabling RX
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

The PD PHY is enabled once, in qcom_pmic_typec_pdphy_start(), and is
never reset for a new PD session. After a Hard Reset that follows an
unanswered Soft_Reset, the PHY on PM8150B receives nothing: no msg-rx and
no msg-rx-discarded interrupt while the source re-sends
Source_Capabilities, so the next Hard Reset fails as well and the port
stays at 5V.

The downstream driver re-initialises the PHY at every attach
(pd_phy_open() from usbpd_startup_common()). TCPM enables RX at the start
of every sink and source PD session, so reset the PHY there. With it the
same sequence negotiates 9V after the first Hard Reset (Xiaomi Pad 6,
Apple 30W adapter).

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 35c30b2..ccf0c16 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -405,6 +405,8 @@ static irqreturn_t qcom_pmic_typec_pdphy_isr(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
+static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy);
+
 static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
 {
 	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
@@ -412,6 +414,17 @@ static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
 	unsigned long flags;
 	int ret;
 
+	/*
+	 * TCPM enables RX at the start of every PD session. Start it from a
+	 * freshly reset PHY, as the downstream driver does on every attach:
+	 * after a Hard Reset the PHY may otherwise receive nothing at all.
+	 */
+	if (on) {
+		ret = pmic_typec_pdphy_reset(pmic_typec_pdphy);
+		if (ret)
+			return ret;
+	}
+
 	spin_lock_irqsave(&pmic_typec_pdphy->lock, flags);
 
 	ret = regmap_write(pmic_typec_pdphy->regmap,
-- 
2.56.1
