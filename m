Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447432;
	b=vulCn6VVgTYzlfx8wQbKTkNfuzhpLeIgpTN/C0+CV96uG2pMV9ixMcOieEqJUDXXXuPN
	 hOfKLDrNPXUXjyXtrAfv0WX48VQyNQn4VGvUwlrsSQh9Q3H61yZ8FQUzBLNl6nvvQDgEh
	 3x2YQqBSlgKip1j9jdx2xJ8t5Tyftxymsr3AA/fu9nHtrvYLlel8y39gNGbkH1VnMY0pG
	 94J2iElrAAl6X3aa1JmeZaNon0i+A/gYEOE0smMyjuTy8f6ibmF9VJ2+HwMEuFQPiUm8N
	 RhE4EVKL17eA1yHeYAKjqFRIerJOha9WqzYwLsxjrHy10TjatWKNiRsOLxi6Ln0OsdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ztdok55MGnFfYwrJ8Qq0gr+XCO1zieIG0ic0/i9olnQ=;
	b=CUhhTMw3aEouwMBHtCXDO44X9+QCnZ20dPDSJ6xjYwfLQxiO9+PX1Ih1sXVtBv8tihjF
	 9iyvjbxyHYc8MpgiOIXKRUhB8LxKuUd0RxZ4kdctW9cWBZcn31yFEZ2A7hCPQC1thyLq5
	 Ld3KZY+O947354Ex3gdNB+UuYGxxr9ssj0Bo72CtTX1hIdYKfdvZ5J/fmQrEcVGgHr/3o
	 wGkm+b8KTtGGKxFLQtOY/sqAjZOL+LUcXoO0I40b9HfJeXNzF8yOzy7oksr7HV1WGA9+c
	 7mf0Kj8OFPvU1oTnRrm/absahdVwc9Tqc955pmEQDpzB+jo8Tiuio3if6iZ7sMxMGzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssipNIpd;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F46F606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F46F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssipNIpd
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c599178442fso747592866b.2
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447431; x=1799052231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ztdok55MGnFfYwrJ8Qq0gr+XCO1zieIG0ic0/i9olnQ=;
        b=ssipNIpdtAWHuvVl/2x4djxfo2VBUVu/akdwcTqNwfH+MWP5ceE2KmSCPwBqZp8RNb
         kMugB0YD9s0uqxPqJDLgCrTuUthLhJ8D8yJSG3PHwglO3VkzwI5I62u2OqSS7XUo7+nY
         DK/pwTfhFdg0NcXuTNLjAoakax+Hj02BQaVPWZxBMs3gPFbLMiQWAvOPBvIVCZkHAqdn
         oUAYbNC6mMn6F4D7N3kj26VkktiUodwjMVcn6GsFDHGtrG4v6IR5/+eWtxI2HuSQdIqZ
         76i9nwTLWgxMzCu296nMKPLH1BuwkJrmpk/3pdyWjLe2f1eCZotDYo5La17d4SF9Fhee
         4bJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447431; x=1799052231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ztdok55MGnFfYwrJ8Qq0gr+XCO1zieIG0ic0/i9olnQ=;
        b=RajM+3IIlxaQeMMf5SqC5oy3J0GnundJYIKifHCn0EyFxBRiiUJGXqOgIofsiKMCcb
         ghrQxKfJzndIegwdofmFZnGulhpEzR/pbu7DcKI4GuZx4KLAwmzmQxIXz38qfZoyabS4
         8LvcZaJ5LsbM9V8RWCaSW+pjW1/Skjn4UTKEwL23iqMoD/5k8D/C1LfbZ9TsBDRBzYKv
         DWmKB1aVTVOz89/tj/U9SR3aIRd9R0GDH83VTwPHuSzkhQi3ZJV8hLoOj6RaKNSoxdRA
         qY6TtSsJ9BiqD6FyE345oCkAfES9H0dTiQZjANXRMJXeYgd0JVWUVBc0v6cuHvC+SC2+
         2CVA==
X-Forwarded-Encrypted: i=1; AL+hErGqZketQbiOAlutqMTJF55zYClPXH03aEC3KW91fHOty6f9pbxOb0DNi9Wgks/xw0dodg30MTxpNOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAp6MrI2A9x+dRRN0yH7HQEPvFXPR/6NCKecqySKqpXiJK60Sm
	D2Ae0vcOLJfdBN0L7kNEN5G5cTVZWoNEBDwAwtHuoBAs5Do79s5meQk/
X-Gm-Gg: AZFdTZej9pze//xm9j75HjD2TIGLIyjeczeK41GW00+cxJtyKXGmTUnlaarLzRkknz2
	EfdTbY4vp6UKNoQyKAE9+0aPFf9YJrwvgS5oDs6HcQsAanmfUls+YkKgznX+Xsbc3I5t5DujP1s
	75T0oQsyW56SdZSB8tx7y01B7/s92/Ru+s9lBiQsWUZGWeR9nxvSxXAMhr0+gzS+LK4ME7f5uUJ
	bv/taoKm6BD3HjOCyw6XOqeGo7IcJH15cqyB4iJirY4VSHLPBjBqIXIt96ZhDLWDbaMxm5JdTWi
	Y17qC0AANTUZb1G8bqxCOr7O7jnlXmiWMmjfEffx6hOReTGj4ZjW5i0aUb46iXUmf1O4TRBk4fO
	s9K2UvMt7IauRlUolPw4AFv0YvYJNmRM/Ii70N5ZjD3lxpWDXndb2K7omR27DDd9kHEMXgXoV8n
	nZy4biW+dTNvKkO40tWMIcj/krInosSrHJKLqPG81smHtlhIukzrsvWyF/yX+UeqZg/RAAbtaM8
	9b3cZwBFCR3788+oagYcllurRLan9/yKLpfvukKQYxGDMfsBlxUZ2zKCrZTIGmY5fcXaBNEbPch
	1SJ6h5zde4FgjOF2sMa0+uGkrHE6dnb3FAJHl1+SiZDEaE+Be9CcoYMq9MHO05GKG4C+TrRF93B
	ivosgug==
X-Received: by 2002:a17:906:c112:b0:c55:8f9e:ad15 with SMTP id a640c23a62f3a-c59ea949095mr1103186466b.43.1798447430752;
        Mon, 28 Dec 2026 00:43:50 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm763124666b.46.2026.12.28.00.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:50 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v5 2/5] usb: typec: qcom-pmic-typec: pdphy: fix the Hard Reset frame type
Date: Mon, 28 Dec 2026 13:43:33 +0500
Message-ID: <20261228084245.50421-3-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com>
References: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com>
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

The driver selects Cable Reset (frame type 1) even when TCPM requests a
Hard Reset. On a Xiaomi Pad 6, an Apple 30 W adapter never cycled VBUS.
TCPM gave up after two attempts and the port stayed at 5 V.

Set TX_CONTROL_FRAME_TYPE_CABLE_RESET only for a Cable Reset. Leave the
field at zero for a Hard Reset.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 435e076..07eedf2 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -199,8 +199,8 @@ qcom_pmic_typec_pdphy_pd_transmit_signal(struct pmic_typec_pdphy *pmic_typec_pdp
 	else
 		val |= TX_CONTROL_RETRY_COUNT(3);
 
-	if (type == TCPC_TX_CABLE_RESET || type == TCPC_TX_HARD_RESET)
-		val |= TX_CONTROL_FRAME_TYPE(1);
+	if (type == TCPC_TX_CABLE_RESET)
+		val |= TX_CONTROL_FRAME_TYPE_CABLE_RESET;
 
 	ret = regmap_write(pmic_typec_pdphy->regmap,
 			   pmic_typec_pdphy->base + USB_PDPHY_TX_CONTROL_REG, val);
