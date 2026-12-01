Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115051;
	b=pcx+KoYa0YS6uIZfK6pXa/6z24L74S4LvmF41Hi63uyVi1W6rO+b1iQYYbZvon013GWe
	 V/0ly0thqnWtgvJrpSN+mEtInuTc9TQFM3NypwKJycyHAhlUKFO2QJbuKExcFadNMbySk
	 LAR60xIIj/ogZziHKRKonLmVf6670S0bf1cU4amlcfdW/C89i6lIzgU36ekz2DtTPE7Qg
	 jBTrajFNyZkKbKSifnqxi3BlMB7xol1nddspwsQcYHLYM95Qs5StC4YYqL2hRHPdP3+9S
	 Yo3mvpDveMmx4wC11MsybZz7ZgSG0E2bSngB5L0RolqChZtewTKtNZ61pynCBimbOIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Cjy8Fv9+HkTT6uXVjl1rj8fAcJl+w2brZDU/aCFyGZo=;
	b=zs0xQJH5iQbRMXoVHnGj/q+zlr1cqTBWPDpEp8DfzR7b1WrdZ0labo/EJ3nfdnKk0D6w
	 cKNfCgNcfX4UeGJvhI+eN/1zBdQCqPZ7PFfSn9YMEsP7W+Ml9qjie/27tl6kMGtLPWrnW
	 qnVFYj+G9/IoK19u+5Dlwq6Y+g1IBy7K+REK0lw2ovzemj0L6O+6zxvAzXEFV4pB8Jf4k
	 ErdMLwFT/S+XJFR/NIDRcUyhIa5s+q0b/E8ilEFaUpl6IL9iva7dAgWpgDWNJskvkbRQS
	 eFoRBv0N4GxFIA7rEnCeWOnqZAYoiaVtrfwUo8Kw81p2CV9Ff30YUYK2WTo0B4Vlntg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lIGnKs92;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E21606A337
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 08:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E21606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lIGnKs92
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a357b1c649so6513294f8f.3
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 00:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796115050; x=1796719850; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cjy8Fv9+HkTT6uXVjl1rj8fAcJl+w2brZDU/aCFyGZo=;
        b=lIGnKs92N8ohlkTHMvxRenYs+zbsInzX8Wo4Zu6YUHy8coIj838t391gNxgL3ICZdX
         A+Pi3Mqy+I8rb+/mX5+N4fd1OhOJkumcEH8GyeOC+SL1Ls/xUNeSMO33bWxHUfcVkHtj
         CH434+2BAJ72RDeN+IurIqvI6zWSZRURWD4MJuhK75UUHFO6CwVzkJznGCrwVPUNrJAC
         ObGmErtEDY44kZdHRSfvsfeHaO1ymEJze99pU+LInEz4ii9ewnZKaw/0gEizn1UGArYJ
         2nad7hUxdoSeYFRn6rsVCdVw8R0Sy0vTfNboYmTROR6SWxffolksbYIx1/POWd5XJwei
         UDsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115050; x=1796719850;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cjy8Fv9+HkTT6uXVjl1rj8fAcJl+w2brZDU/aCFyGZo=;
        b=wNbbD5SPM+VASwXX4kTyyBaDck4NaCkm402zN1Q21Yo69WdSpzrzEJA4H1KL8X9tCj
         JImU/1Te6ebM6r+pc1cAt+lIzM3A22gaKJ2Qk+x+KLeZmTit164Aew/b013EnmsEh7QY
         lpp14bd/EmfvtC8LJoeu/mcThen7jE71xWwmPxIoyVm+RVmFydrNrQadxkE0zH+IoIn0
         PdkEMjAhjK/onmj8SG5/mo0phUSMoCwXUqgKvNHzreETpEAwQtEyE1NSER6kzH3dKoAk
         KmSG1zD4q8YVCTi34ddV3qqeEGMObR1lx7bqmqic9gGpodt2rgdCvqvKK8k/dq13QC0c
         Nr9Q==
X-Forwarded-Encrypted: i=1; AL+hErF3oSPM9tjSBBrtqE1gaTK+z84G66Ivw4/i7DSAWRNv2oFINwxX8p+pCD/TrLr0PnesKTVBBRPVVPw=@vger.kernel.org
X-Gm-Message-State: APuU4Z85RPjuEhTIagrDmG47TPGv6iDz6xm+7A7lSE+oapmnNOy4ax7g
	0shCtK9E3T4tGim0RRLmkyVI88bF9Nfv/c/9rJqGEbz0lG/dy/F7wVeOABsfP3cxU3U=
X-Gm-Gg: AZFdTZcbsPUo1WcNvvVkbUXXIr+xTmNiDmlL/waa6YkH6tX33QPII9S+1hqcJTcdG3w
	KXQsSWcskCbm5LRGtmpg8UoI4dkWgdfZtd5UKzvRAfEGkusLo7KX8KwQdcdNf6rmTgL7oJEfkDX
	lr/CbQNMzEMCXid6ylW6RHAdaCg4Fsso0njyN9NkC6dGCDY9t4TI25grS2aXVD26X5eyp+C/8Do
	Rcvgf3+hUOWxclre4iVvH7ye0QmS51uWyu/lljDnwh8btYkUqZ5ry/jcaqnBtc4ogeW4jm3j9zI
	r6xAesTPUXbiiGflLEIhfXcxe1ZCm7A8Cy8rMpN8ugs0LHrMFvq96w9MHp4kbNQGZgeDqGSOp1h
	nEKcUr8Nlly9AshQrSPBvCSAyFgZtdByuSL1HAwonkKz2T5Hcj5JLj7PDFMQ8OJ4b5QmnYtSV4R
	MSKAeVITMczmyotJpM8JcNjR5ot+Dm01eJo0H4cvcoTpkchiDY6tW3hsVEsERP9GtIZLlSQgyqU
	LmNMzAPEwdeb9QckkHNhRm62sPSeNPKWVqkYVlK0HvJHiXVPrwbG3WSWbQaf2ifuPD6EMG35YzW
	06jCJhvGHJlLTGL5ZODrrYUqSONfcULyXN/7z+YUCuQgfF59k58=
X-Received: by 2002:a5d:64c6:0:b0:4a5:1789:90fe with SMTP id ffacd0b85a97d-4abb19c1749mr72883833f8f.32.1796115049658;
        Tue, 01 Dec 2026 00:50:49 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm2139663f8f.32.2026.12.01.00.50.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:50:49 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Tue, 01 Dec 2026 09:50:46 +0100
Subject: [PATCH v3 2/3] usb: typec: qcom-pmic-typec: detach the port on
 probe
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-topic-tcpm-qcom-fixes-v3-2-8dca0188915e@linaro.org>
References: <20261201-topic-tcpm-qcom-fixes-v3-0-8dca0188915e@linaro.org>
In-Reply-To: <20261201-topic-tcpm-qcom-fixes-v3-0-8dca0188915e@linaro.org>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1287;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Mm3caWhU8n0agiz/xTSXZeymhqnNxmxzjJyTV71mY4Q=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDopnWkBoomPtatNwo9O1URLvB35PEUQy0mQmZhpz
 Yr9DeUGJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw6KZwAKCRB33NvayMhJ0fw8EA
 CmjPjLeNw6yLQ8nKEErgzczgPAO0/SXlFCSk2pveF5PmcijAOtU7vj/bqzO9hx173L0SpDdEgcbKEN
 fPzu+G+TvuOcDB0t8XyCU9HHdDNL+ofORf+c2zWDS93UNfqZJ6tqnlFV7v2c6jGuowyGFP9bbgNRKK
 aYW5W3MasYAtwnWj5QZPyWzYRqWOo8/tBa+h4SIShFHp5N1tQOahlhGduuW1VDGELmVAL64Jm3opl3
 I6T16r4Q3sMKNXEZp8H/k9bqlgNAr8kGzGuJq6YcmUQd6jMN18t4xgLI+EaHGpCKxrgoVrWgoIzncp
 WgCeBz1GQ96UjTlQ0OQs/iwdhLJiW3LwCyQtF1q4T1aOgKEwvpgJ/dd8Xv4Isx3DJm1m6uFtv/XfGe
 PhTu8/pH2m+3/nx9CqT31CDB86cwgI0S3MSpMRQ4q+ZNNWfVEbnAWJh+UEnomZnyit/fTwkYI2ISfV
 dTSUif58JfkZj/MtQv08l/en/Vln+WbCrP2+Lw4wI8UR7yxsdLAUiosCpmSuohxMBHMQE95dm0i3xT
 shl1aLaIlJlTKRburmKwaai1maxDukKCh0mLCiku0EG+6WFbE+d5UexkGZUDfymeXf/jDz2avq7I6O
 b1u4KAxqLHFx6w2KP2E5fHQ4060TLFCLnZFToOXY8D2Sb8nbZmWfaqFDFdIg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The Type-C block may have been left attached by the bootloader, force a
detach longer than tPDDebounce so the partner and TCPM start from a known
state.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3e7e56..948a15b65c01 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -782,6 +782,17 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 	tcpm->port_start = qcom_pmic_typec_port_start;
 	tcpm->port_stop = qcom_pmic_typec_port_stop;
 
+	/*
+	 * The Type-C block may have been left attached by the bootloader,
+	 * force a detach longer than tPDDebounce so the partner and TCPM
+	 * start from a known state.
+	 */
+	regmap_write(pmic_typec_port->regmap,
+		     pmic_typec_port->base + TYPEC_MODE_CFG_REG,
+		     TYPEC_DISABLE_CMD);
+
+	msleep(200);
+
 	return 0;
 }
 

-- 
2.34.1

