Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525123;
	b=1UY8xCCwX6XMrgSXDM+8+zPgec5xGZTxAC+ZUQHWGOkVsjclBZ3gbLS+UiouDQQlSyKJ
	 gSn9LUPYWd0HHDdNDFQmAE8ziu8k3g3rLrx2iwQbeMa4gFDQV+Cck8EFqDSroL5gg3xO5
	 Eg/Lx5Nt4zyBwYIrTZLJImeCzxwPkblagYnYdZBpSQMz1UhX4yk2TL0m9qrywNpsjTahG
	 BNgk7UQRUbq4+CudgN7qt7km55q7Wi0fmB+gqNoK8olzOBI+Suw9SloYtHOMSLWwmj/1D
	 ifY3sUwiBwMEWC9kMdVoMKOFZKGAVtHdMIeQOfPoTwQCWolj7LzHzeeqvoBbbaz3tHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7dI3JwhR6fpsvHmKLySvJpb1hSL0baEjnxnqamYWGbo=;
	b=iS2ziNQCsGD5UBwdSy5KZmy9egGfWKwH9lZk8YyfhPsYnAZHxri5kpxo0j5ZArd5uimE
	 d7BYhEvqw6GwuFlnGui6fDj3rDfpB63fQAHgYWuyygdxe7oPyE5SNoWD0usI5tsWjQ/FI
	 lbkZvInYDvezLGN2vQWxlKzmj1wJvzf986x0fC4rzynTSw9steG5OTfdFPLodEtyOP8Yo
	 jqqlnL5UIlmyFNLNBn0T0abC79Cpqj3PQzKrP7EnfrOG8K49oVQaNOVEnqN3iaelhDLIC
	 d2Gxw9LH/LR1GpXtCXIVMrGAmd4JFF6kHDVNwJ955knhEXa+/4ZZ1g94VbRtSbOS0vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+TKITrR;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C0060A3821
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 02:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C0060A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+TKITrR
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso5162165c88.0
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 18:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525122; x=1797129922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7dI3JwhR6fpsvHmKLySvJpb1hSL0baEjnxnqamYWGbo=;
        b=G+TKITrRK4EVxWmiS1NCz3C9li6Oj0X/pkH52dLoAs8HoOKpgWbGoyPME2PhptS/bX
         fH5397olsIQIr9qYNf7tIoiMyeuyalQua+xK5FST7ocaiqqyPZ8PmOPbMUYz4U+eMpDa
         QxxKBFor9S2WSz3hEyJFpZXhaLBnWCsOuBnIttxd4ImNsaUaRq9OcRVN0aO6kXmjYf/J
         iFAPHaHSCAxBMnfd2KkjMTncItgETO3NN/z1TKMg8NLMyoKWcDWZ93Suv7EleN26aQX5
         WbPAojWEz2H5SwdJlbQoKfYhvkEeZFA2SmyKA/Idx0JCNMb/Ypye1cJLT/u6dKNd1B7t
         NNKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525122; x=1797129922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7dI3JwhR6fpsvHmKLySvJpb1hSL0baEjnxnqamYWGbo=;
        b=okBwlSEUjj3m6eUjSjkgrETQErMB0l8eYfrK7zrCzQDv62GiCoto13+Z3Z1+koL5Wy
         xNFSC8p/wpb81WQq39euCJZkILwkR17H+uSg7IvwARw8FGqjyY8QotAMJLpBewoNVWD0
         TGnBCADjIYeYcXio8RxoZmH1Ra4alJDBk4AzQRjIEtQcT0QL1tbZhkjEJeuq9f/jCJBV
         qgapGmu26KaXhJIoD/l58gk7TL2ZUtMTSmGJOpeidP0QDNCvLieLlHEe524ij9na+PP/
         DD0N/n1r0uDbCqCr5HPpme0xgRRGrepziSU8y7oC6MgwoiZFHHsjSB5I9LgLk0kcibo+
         v3Tw==
X-Gm-Message-State: AB4q+uHc2Y047modcEvbk1i58dwTISFrLVVQuJxDITVlftNEA7JxFekK
	Du4AwnGqe5AlhVA4EKTFzf+0+ewtXV3CkRhJNw7POdDgBsGQA76aOAY4
X-Gm-Gg: AZFdTZeyE80WPKIe/WNNEmA/XFKZNnITkwxiT97BUbzwD7XuM6Fk/HUY9L17HxCUVZy
	xq4obdsloH6F6h1BTuNv/MpwO8/KkTdDtV6yOR8xshh86mvAu7UTgAmRV9dC/k7zFGFiSujE0Yh
	3TD/dHKesPwt1nUajvWDQRrf5G+yUsrPcSx+RpMfgA+fWUFKzlCy75pQ3RVVb097Y1wbHv2b+Ah
	Ce1dfDANDRNlh6c3wDPz1HD2jmGT+xwK8islCQlsxaUr7VAs/VN2LeHazaNWz+dw5gzm5dXwpLv
	EVCM9x9x+HVxfFt9ONFNKc6/EwvTFcer4zPpxnvBDhni6MthuYw1zQdNPixfrbHQpd17GFTtaLf
	IgfrCgYuJrNgngWD1bma2o/J+WpaJJITmW96+8BujB7Oa0sQE19Qoci8PfWry7S9+1Th1hHHWeJ
	velRpj4QjaZPX4xVtZmBMnz3R7IhX2NyVZlegGgtWT/sTBE/nCjGttxYncYNaAz8YjsmR7y7TYU
	MGE1f6TuNc6fSrAA227vb+3a+DpcVimrn1rGLuBw+xXtqiwo5xgE4mTQQsK07Equ6rfZtTQf+U5
	ki5oMkehzlfu69RbVlkEE7sikPN0Q3fFl7zwyihMdrxSeB6Fd9mSTMln7/43Pgt77wLzmLiiqZJ
	P54zNDD8K8iVl3eF7bfKY0SaXPPrbVdmZKDfplEhrgK2UIYUgGkcy+mn73YjpBIkj657GZ6rSsW
	cp0w==
X-Received: by 2002:a05:7301:7183:b0:386:b6e2:9fa1 with SMTP id 5a478bee46e88-387521ff696mr7271310eec.34.1796525122066;
        Sat, 05 Dec 2026 18:45:22 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:21 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 11/12] usb: apple-mfi-fastcharge: Rename battery variables to psy
Date: Sat,  5 Dec 2026 18:44:55 -0800
Message-ID: <2ccb008252a1b2f6916edc9bf3cbb1876139511d.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

The power supply is registered as POWER_SUPPLY_TYPE_USB, not as a
battery. Rename battery, battery_desc and battery_cfg to psy,
psy_desc and psy_cfg to match.

No functional change.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 34 ++++++++++++-------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 71dcf5f0bdc4..f6355db6ec99 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -49,7 +49,7 @@ struct mfi_device {
 	struct usb_device *udev;
 	int charge_type;
 	struct mutex lock;
-	struct power_supply_desc battery_desc;
+	struct power_supply_desc psy_desc;
 };
 
 static int apple_mfi_fc_send_current(struct mfi_device *mfi, int current_ma)
@@ -178,9 +178,9 @@ static bool mfi_fc_match(struct usb_device *udev)
 
 static int mfi_fc_probe(struct usb_device *udev)
 {
-	struct power_supply_config battery_cfg = {};
-	struct power_supply_desc *battery_desc;
-	struct power_supply *battery;
+	struct power_supply_config psy_cfg = {};
+	struct power_supply_desc *psy_desc;
+	struct power_supply *psy;
 	struct mfi_device *mfi;
 	int ret;
 
@@ -192,27 +192,27 @@ static int mfi_fc_probe(struct usb_device *udev)
 	if (ret)
 		return ret;
 
-	battery_desc = &mfi->battery_desc;
-	battery_desc->name = devm_kasprintf(&udev->dev, GFP_KERNEL, "apple_mfi_fastcharge_%s",
+	psy_desc = &mfi->psy_desc;
+	psy_desc->name = devm_kasprintf(&udev->dev, GFP_KERNEL, "apple_mfi_fastcharge_%s",
 						dev_name(&udev->dev));
-	if (!battery_desc->name)
+	if (!psy_desc->name)
 		return -ENOMEM;
 
-	battery_desc->type = POWER_SUPPLY_TYPE_USB;
-	battery_desc->properties = apple_mfi_fc_properties;
-	battery_desc->num_properties = ARRAY_SIZE(apple_mfi_fc_properties);
-	battery_desc->get_property = apple_mfi_fc_get_property;
-	battery_desc->set_property = apple_mfi_fc_set_property;
-	battery_desc->property_is_writeable = apple_mfi_fc_property_is_writeable;
+	psy_desc->type = POWER_SUPPLY_TYPE_USB;
+	psy_desc->properties = apple_mfi_fc_properties;
+	psy_desc->num_properties = ARRAY_SIZE(apple_mfi_fc_properties);
+	psy_desc->get_property = apple_mfi_fc_get_property;
+	psy_desc->set_property = apple_mfi_fc_set_property;
+	psy_desc->property_is_writeable = apple_mfi_fc_property_is_writeable;
 
-	battery_cfg.drv_data = mfi;
+	psy_cfg.drv_data = mfi;
 
 	mfi->charge_type = POWER_SUPPLY_CHARGE_TYPE_TRICKLE;
 	mfi->udev = udev;
 
-	battery = devm_power_supply_register(&udev->dev, battery_desc, &battery_cfg);
-	if (IS_ERR(battery))
-		return PTR_ERR(battery);
+	psy = devm_power_supply_register(&udev->dev, psy_desc, &psy_cfg);
+	if (IS_ERR(psy))
+		return PTR_ERR(psy);
 
 	dev_set_drvdata(&udev->dev, mfi);
 	usb_enable_autosuspend(udev);
-- 
2.56.1

