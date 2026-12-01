Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115051;
	b=rOKZun7JzEkKOm1Kr5NWoPqS30INhTgfo5WlN+IOyMqkKSYsDFr5xJn15UnvcMqXO7m9
	 tQX2KM/IDb+HqgLQ7+aoaGeRjW2uAK0MWXV8V4ezD9mINWGtY8bHelGNV6wLob3c36Vjw
	 HgoOGzW6uAmFtGVtrUIic0+3PaOKhkL9N7ZEm8lYKtYSbmTEzGJWZdkr33DAefTy081Sf
	 /vAoa8mBZl331x5JyYv7z+1T9/7a1NdrUSvWiziqJFsympxyYJNlYuShSoxIdyXbbpdhs
	 lbO9SdK+Jx9TDTe/3iozP4k1oUlcOgBzsTcMtJGuKYJRIQYC2qZU4bcQyorWTrj6O+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=N174099ulxl0UQCV94BzXQ1uDeBt1SOfenpdVGMl2WA=;
	b=Pf7uUuCvFlhHpbJXj6YRezHyN6ZstSDFZXVKmqggGJAHeJsGjsRZghgpDF0hNoufIukO
	 tk0Z84cUSoOB2M3eVvlJDstWQGnRN/cv2NKswTKwUiJzjOcisMWawhFBjZvLeSG2gK+WT
	 CJe9ljKF2col2WrZqQpF+/OQjk3KD9qru76Nu82jMqt6xZDVW2gyJ2Y4mN06zzDlgGtbQ
	 AGlGium02laC9UI50VJIT9AJNgFkaj7+72lbZVBk6xk70yUtWlV+tkTBvGBjqw+qBh0YF
	 KGRPGfi98L7oiO458OegYXqcIeuZr7pYfBpvC+n/ISk9qA16+WIKkRa73dE1UKuxu8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="L+X/uyqF";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF397606A331
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 08:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF397606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L+X/uyqF
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so10432003f8f.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 00:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796115049; x=1796719849; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N174099ulxl0UQCV94BzXQ1uDeBt1SOfenpdVGMl2WA=;
        b=L+X/uyqFzLyx487CGpkbIXEcHhhfE6/WDh2SM520fI5wfmXa1PlONlpp1Ggo8iQXET
         N0LnM0z0Gjipqw7lUXpSQY6HQIwQ4SVx9bcMHMK0lsqMqrg4ZrtiswVs9BIScOjXkdoA
         WhBhosexMg0lBLBf3feDV0cXRdDvvXaXz2xa+DLR7AO+mWAPTsbuQX/Ml1vFlyZ6zrW8
         gWpauYIQrwExNxjG50PpM1j0wlrsA3CSDGi1y1oeuK1wxRr7NuybyePshzDPbKxyhQ0V
         m5w1k6vqDfWCw1wzjj/HEmZhMPXUhbLtXU+jkQ36gMP/nQN3GgUCoPIZdOqaFt2G1KAv
         Z4oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115049; x=1796719849;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N174099ulxl0UQCV94BzXQ1uDeBt1SOfenpdVGMl2WA=;
        b=u4pGOptNukYC4q3lz8i46nElx6caWRWl1+SCE5mGuILwP9g62RyHaHoZXIIK+TYA+a
         vtLF51gfOfijwulVe1YPW+ae32Z0mkboXOhJ22ijPewPP/lLC1oJRDbgetn0s6vjk9U3
         i+7tXCEgyMIgHqAt5dr9cIiEPOq0popprj/zCZW8EPNqDVfK0EngKRahDh7AUGx0/C2K
         NZqG500heE9ZQA6jvPWVFWvPallke/lCPveVHdqtTq6E2PdCJpvla0o4u6Htle6mQbAs
         S3Wl0nFQCq4bsc1UKZigVbGxZJja4vkQME77UjFXSbgKi9WpZNnOa1sX9bHvf60M5ajw
         9acg==
X-Forwarded-Encrypted: i=1; AL+hErFzFUz6RmKZbDYx9lK3WMLh0Vudy07/CXJY+AsrlFO9//kG94DehpqD1DpybfBDPHP75sS9M4vlvGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z95DdGSQzAerALaS4PxzG6BH7Hzul6SdnW8qpXmWL7obiC9abnM
	R2TU4HyqoeuRXno2lG5Fe43jo32IywaYLQ65PfKj77tEK74ftP4kvsF077KuU5qGd/w=
X-Gm-Gg: AZFdTZc3JbFuhFwNNlzZtCrmJZWgm+A4bd08ICC42FkeYnNRgbhA55cNespp9locD9k
	XBcbfQscA9u4SaNDF1qcK5QyhAo90NRUmnP2QXWusrb2HOYKEFDnggzqvNDRPZHB5Hnsg3fNAge
	f/4/xXjawdnIvXNKzDaWQN7OUkc/4xszm2aSZ0hYtTbn+HWmuo79mi0l3fklhHNqHWqHHBLD5+3
	jeH2n7WKq1BlC+3Ll6hl9aG4AlsOSPbBA08+M4rovQYWKx5nZErXBWZPzBOKvQG/gYMo5uFQXaI
	BfmhsWW2GUAo8O0cOJFDTTBWHAjm4gFaMraI+NsJQPCQFkUhH0PQ6p1woM2NebRoYCk+YGY4x6p
	S7qzLWPEdDXkQAwf78AzXRqtk6KoEhIsHVGX/BYur7S/siymsC/uRrpUslmfGUd4aTpnW4f1dX6
	k5O+cRvZoZDuhWDrbKMO/q06h2Ed1QKD/ObckrWvcPU+fLuBVK/wP6rYPPW8EmhtY9vmAQuSGpI
	ChAUCz6sqW8VV7zIwVwsr6MknJMWS3joPwZHahN8uAJsjiYX7sqBvEYq+zmDErPgeWCXpUzoqjM
	Ba68xReMdylLVIw9zlQ/fCKSYMTr8ekdwnfzxZIruGUGD6x+Y8kiTgo2wIPvKAhrXOnOVbg=
X-Received: by 2002:a05:6000:4705:b0:4a9:3fba:5eef with SMTP id ffacd0b85a97d-4abb5db6cd8mr67777592f8f.24.1796115049068;
        Tue, 01 Dec 2026 00:50:49 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm2139663f8f.32.2026.12.01.00.50.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:50:48 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Tue, 01 Dec 2026 09:50:45 +0100
Subject: [PATCH v3 1/3] usb: typec: qcom-pmic-typec: pdphy: disable the PD
 PHY on stop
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
Message-Id: <20261201-topic-tcpm-qcom-fixes-v3-1-8dca0188915e@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1303;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=8VjA4dZWUwiBGCmCvLy0CnrFqE4mgOU+jnl9ZKysrq4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDopmCp/8SnxJT4S4samUIU0F0fihlGewqN/LvOTt
 KJV95hyJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw6KZgAKCRB33NvayMhJ0YiuD/
 9rHxpKCd5+fHvPsutmh/onXL6OpEPVRUH0JZUzvIOp16PB/09ysGoGzDSHf2l4DwPIVwLvrlzMQ9/o
 wJ1KQCFrLFTMjfAxvmuw006euFHuS3NK/IY7JPlWgQIXTKdM15lk3y1xbNI2SJ7DdKyqiF2/XkCsvQ
 vRUZLm9cboIsD92UA6FI/uzkkpkE/5SQihJkicUeeBRg1TUHz7NOS3iaFkydIJ5t3bczAcMoyBIReM
 pTe2IUVE10WTorBrL83t7LbXRrA9q4ME/UDWAnuTFuvN1SCQlrrhDfhhDPZr5e13ju8aissvHr4onY
 cFw3dYO68Yo4XGmUNXivzBBMNY/nP55medhAJB4/rmxR27C2NWIceTvVjjgGCYvg8e/5v1U2XWdHJ/
 AREdvnQkswxm7eSUrMr4k2ndBHWgAi2nQUMhgh3ocq1fIe2IqbPy6m3kyY4D+gUrUxUNq/kPhLfc1m
 1c52N7QDJmjVQpH5uSidnIjwsnm9xpWuGclLd9Mad4vZer6nacwXycnfE0zBbVtHzRTAuejLPhBjtW
 /biVsO80dW1R99CBuiR/q78gcp7ykMW4kDr0urYQW3il0cYoVfH1vYooo3vljpTJdAwo1ZiohnfOoj
 w4bkHNzePwSzv9wDac36z9P6BeekKGXJTq7uzozDEXlyVu5/n+BZiTBnOBgg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

qcom_pmic_typec_pdphy_stop() only terminates the ongoing transmission and
clears the RX frame filter, the PD PHY itself stays enabled.

Use qcom_pmic_typec_pdphy_disable() so the PD PHY is also turned off
before its supply is released, leaving it in the same state as before
qcom_pmic_typec_pdphy_start().

Assisted-by: LLM
Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 435e07659d65..08cf65951796 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -545,7 +545,7 @@ static void qcom_pmic_typec_pdphy_stop(struct pmic_typec *tcpm)
 
 	cancel_work_sync(&pmic_typec_pdphy->reset_work);
 
-	qcom_pmic_typec_pdphy_reset_on(pmic_typec_pdphy);
+	qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
 
 	regulator_disable(pmic_typec_pdphy->vdd_pdphy);
 }

-- 
2.34.1

