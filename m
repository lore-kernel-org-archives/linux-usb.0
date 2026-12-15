Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347398;
	b=McCOlqQlxmlSgY7PFNtglSOCWL7WSP5cT9cLTS7BbXer3/7+ujlz1x0t8JL+M1VDybtY
	 8pWVYgQD3o2u3l7Ry5fOoaX06ngwEg9cVaO1WxtoPUBNPkztbMFwYxEKCVBYckWjodwWl
	 2QIZFN1qwDe/P//q4QwKFgE3xKjEUo5sBvt2UVjoHRDPSAGREzsOefKUAK0VIXwEmM01P
	 EcDSRnntRcCgXwH2/xYv6iYH6cHDnO0S3pHrQsWkN+j9WMeOUxLsHjMS//hoGW9rVNFWA
	 YjvzseuE9qGk7oHwKLDqj6oTxlRYQ0bXUGjjdYysHzqkSyDnL4xX4+BeWPcYi9DX3Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=0m9bsjLm6DSAp1NvGi9Wz6DZuwxn+JBIOl/2yQYJV+A=;
	b=pj+i7QP+uTATITwq6Mc2BQcirM4cMoU0zqN5wpkV9pDhtyxLylU+puJfJTssjda/G4K8
	 C7m+c6W98SpVE190LbS56oRf8gdBOIRjOz6Wk6+IaI7aWxwSrLFskbUudY6a1Pzfpp2LQ
	 3IIMaV+JjtrOIKzTq+JW0E3yxcmIs6gy4VawGp+08RcOIOhzCsOWkPB3C915V9wUgL4uN
	 7T7mRgoRDNOb2Tzw1i9bR8BLBn367/outjoy1hl2TyuFpvNMOLvOP5ym0/SL+LWy1qHyx
	 UW0xCA0w/z5tdiWalUvQIEtVzDq6LCIx4rcO2L5nXksjnmTpSNhzClrxM5DelxLJiYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3KJ21Pd;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E120F606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E120F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3KJ21Pd
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5588e01920so219127066b.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347396; x=1797952196; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0m9bsjLm6DSAp1NvGi9Wz6DZuwxn+JBIOl/2yQYJV+A=;
        b=p3KJ21PdqWh7x3GCIa8K0Wg7sjfU823HlRg+MbwAWH0aplKmom9coFxkvaIc7pKf2A
         9GysGXEXE626eVJDSOcrq7wMMXIkE+QqdPFffc/Mz5WWlLdFaATMCmCvedMWmoRDeZLS
         yjCUawM0ohmJ9JNgP5x3bo5+XOJZVGeHfeU7sntZbYcKyK9umskmd87HyFcmStTzQgdu
         nn1wAoXAkX4iqXv4KsssoFGvh8GhLozCr/i5+Lx9qLCtODLIw28+fQYfiYkCOuI7B0hP
         JCQgW9TCZkTe85cZUfuXz1B12co+jzXxyuLILEtX4SYOBPcI6OM2KGwSm77TJ8A/b7KK
         XaYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347396; x=1797952196;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0m9bsjLm6DSAp1NvGi9Wz6DZuwxn+JBIOl/2yQYJV+A=;
        b=lY86P36Tfn9ElMUJvcx+UIRkY0T4OiIAsKVfsY6846C31aOwC9DJO7kLnMdPzHCq5I
         ul2XV3uJqGWyprfj2uDhEoauf9Kdf+uOGEBuL0OMYvcWpbbmAku3r+1KJ+tgo8+uyXd7
         7c43bXm1UN7nHmCqhqVURwQb30eTLgt85lmOsTZEXRGbFDNKCY1qZjptwfGfkNrgfwRJ
         FD7Od2b3YYq5t2ktJB8vnpu2OTZ1c95WWLrS6ZmNi38eps4Mcf6uuKXmW2lHSJWYBN4Z
         aDg53Dbt4bIHxyXjin33uteeJ/F7KFLKNGWDIKFySR9j+A8H4TxMDPT/zC+41qyDj4O2
         xDFw==
X-Forwarded-Encrypted: i=1; AL+hErHrhX6tCKpjASM1gtxgtOygq1IP5ao9wVKdRii3G5D8KhM+Q5C1YwhsqZea+gA1EZpg7LhbkdVor7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQB46q2+hT0bbks4y5/2MHkUFuF9N/BK1hFsNGtugIwWbUU/Fw
	GJ7796Fpp2HxByyUletTdJQQOWHxDHc7S+rfY/+IoLOHGFKqKQacpwRy
X-Gm-Gg: AZFdTZfgtDiBqKNA59ksOYksfJcckb631BlIZiTItAmP2i1BnIG/IKlFCjNoyWVEpHQ
	rJaEEymr8aEO3qI7u1oHaYX36rTU4lWYbW9zE+1xI0sYYDsWmdPxnQrNwXOnAZ1O9CbrUt0HAQy
	Bv7N8Z/iQQ58Ui/Hw4+F1avJigi5a0M73YDMxrXdSY/346D1xGdnkFKtOfH0QMBzk3lK+imFcBD
	96KJhP20l5R0XHA7VbsKkzMq3v5MCIiSDtpEKTAQabMPF39Zx0CkbKPwDWcrVBlmmtJFdfFxpHk
	6nPeM3OS6sU+eY98xgH/PKCEfgtHwQBeEXPfkWXXA3i1AuVCzvMwRrKizSgX3yFg6tK1ZpagJ7A
	nhsCPWUmQmpU9Q2kgHVUh1TfBkT5m8he85x3rR6P3b6O4iRHN2iO7+AA12YdN4kQ8c6TjtU1Mkf
	tUuBZZmTqLSDmlUH/Jv0teVQHKDh9VgmqHL0y0kpc2Yh+9oSz5m4v0kGvEOUB1pvSEEqQzmMIMc
	YKdIaNNElmhDc71ReLKXrMZk4DUrETSViQW9UPoRLUR+fn6htM1Ii/UJLAtVufe3buRNnnboibf
	y2Xa52v+nysoFUaXOdeswS6jPW07JPgvb5HryBX1mimRYBcYZKUE6Yx6Wn45m9NaUHvs
X-Received: by 2002:a17:907:728d:b0:c56:5a5f:fa38 with SMTP id a640c23a62f3a-c565a6060a2mr186336166b.14.1797347395920;
        Tue, 15 Dec 2026 07:09:55 -0800 (PST)
Received: from [127.0.0.1] ([104.28.225.250])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d6bd9sm70364766b.82.2026.12.15.07.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:09:55 -0800 (PST)
Message-ID: <9c52174b169215a8db0b2fd4ac822e543b808814.1797346316.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Tue, 15 Dec 2026 20:09:46 +0500
Subject: [PATCH v3 1/4] usb: typec: qcom-pmic-typec: keep the sink attached
 across a Hard Reset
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
index d433fc3e7..97eb45259 100644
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
