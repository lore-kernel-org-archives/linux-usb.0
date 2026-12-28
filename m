Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481437;
	b=z6umvnej26ezSNlCaEyXdHH7EL0y0kbQpawrqF88WN2NbfsUUbrMkOwYp0jaTNJ7xYzm
	 FaqU9BSTvhTW4gOQB7sjJ8lep3zW1DF4j664PpY07kx86xs9uxgNARB7Dts5vT3nPAwY6
	 R66wjazqGQRvkl77Ci5AYrd2OwWLfalw/6zmxdYYY6yNzhdegQCGNhLoD0gK52s5aKEvi
	 tiM7i4I7QilQwCspGxvq9ioI/U7QWXlMq/VWgjeHPYLPUfdqVjh4DncaQlfEq1KSvfrI1
	 KvezhGeq6E0MTm89yCXr9k5mkEaiRgXmdXhqi0vOhIpl5DN4WETb3Qb/Pp+3yc5ct4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=n12O1LBCSSPMF8tcrJ5+Wkv80oTCmNcyK3U2QZrbFOM=;
	b=CU+W91T66DVN78TBirpUDStS0hAbcmFDA1Csfvcmqbc63uP1YVAqUF6FnXST1jToMMDh
	 aTV7CVFXH4GV697MNjaqHpv3Nq3HovxdZEoQJ3lkrmgGG40iRWuz7Mt6InxpZJR2+yxaR
	 sMKjC1uD3uOV/vvXP0oLBR/P/XHoSmFDr10O48TPzlAPq+XRMS3ZKRfQoNdFWyuAfzP3/
	 cRRObrF+O5J8yxNQyFPE57lBaxPVwza2sOm86KoGrSvvvyKUEAq4K4Lzqk37ErAMwzGpY
	 vxRBAPSrFH6TxnLt1jpQ9xZ+7ZeOLqwz7AyevZXf1OgTzd12Y92Zw7HAgo/2G3YLq0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C3B9v356;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BkjMECLE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6488606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:10:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6488606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C3B9v356;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BkjMECLE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFkg721425251
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:10:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=n12O1LBCSSPMF8tcrJ5+Wk
	v80oTCmNcyK3U2QZrbFOM=; b=C3B9v356muYyIhT0wi/7pPaPeWrsU1tPSmAk37
	yaTNc9iTVMgnmd4bZIAfWMDZ2gR1uMXueH5PLF5VJmgOQqvsqNj1uDsEME+veJxe
	qh9KQkY+M0ITWtyNPjw/kNgP35+RYDlFTLoNbD91zrXy9opFyTX3AxLkVa2JQlE8
	lzlqSTP4ZOqBrNAXwW5+O6csllSZngF7DsxOVkltdhX45x9v+aTMoDu0PNwWX+LF
	u/HdRUC0f2zL35NYY4VMqiFqx36fLoNDT0+FJnsfiGg/FY5Bi5Y/dikw/WyPjJOk
	Om2rzF5ofOFGJVFCjG6Xez1IKdxZnd5UCdxYAIE/5oiRCVnQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justr8jyv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:10:35 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0ea256364so211147b3a.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798481434; x=1799086234; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n12O1LBCSSPMF8tcrJ5+Wkv80oTCmNcyK3U2QZrbFOM=;
        b=BkjMECLE8TYbY+ckr21H7d4aTvow7fFtQMB9zKjTAcIm+nKHejvYMIEGJkG5xFzR3m
         P+V3r6yP21WZxcKlqz6EH5fIgsOcGHyIPUVSsSdQopw8JrRCDfxVFqMhbPYL+ufqbGne
         XHkUSPRFh8t4aAr7mvETdkbuga8hEHWjEleUf2SvHh5NwCQokEegsMco4GMiLtPMWBMU
         VcASv8A4ZDov7WPpakNqo5uEaUmn2vlGoOTNO7Oqq9djKXMFYE/GTSIkvHFD7T1s7kcG
         R15J14A2qVEmNwWjVAFlk1zpWPX94lxssgjx8LyN5IGf8fctBEKiPGtTS+ajfxP+lxWS
         FTlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798481434; x=1799086234;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n12O1LBCSSPMF8tcrJ5+Wkv80oTCmNcyK3U2QZrbFOM=;
        b=IXwie09eERYz/2HEPKljOef6xrZdw/JLKvMVlz36wuQuCD5U73Vg1LbgtJvZzqgckY
         vkhByOuhL1ROqrIENoog/ucXHm9T0/DEISEa/+H3othUW5XuunEXv+l2xj6bb8vfleAg
         xqrj2UqCKo70pgYzSn9pJWuYraDv9/3kRy54qsks+fnLaWVAT3nhBf/1QTSwOlymEcMC
         aE0cVwkaUKl8BRrApGiV0F7Ul/cMJ01/fEaZROS04Q5dWDjbT3nSP28BwKp2h8GICJDu
         ApC3EKTbpieKollMGL7EcglyDpgA46napyI7Ip/Yd3c2zFfe8brMnNpDBe/pfS2Cb66P
         s01g==
X-Gm-Message-State: AB4q+uG+2WGAhac4IeOcKzrx3LsWo2Ju3hbnbNf24UexJIEhAiheuISB
	2zoKkGUu9fEj/LngxRTHjREkFQZ1/CFi1llVGDnPDd89jCxG342uR+ymkSIzs51sPXf0fG8uegM
	t6jKgmYIKehQ6QC61NKqOw+p+UIfCAwVS9q5j6zRsThlAIqs/8JEKqqsRz2S+plE=
X-Gm-Gg: AZFdTZd19HJOKuxj/wGe5fjn5Y4ujpUN99y5RH0x/lUNOlAi94v5+LERI32RH/uWcqJ
	5nORgrkMOrS2Oaa1weZRyxKJdVw7PxZhbDC4tf9zL2aG2mzw8hWaEhpyTxFKAh3aRlpykCrXPGc
	JEmoTZKhDe3+vlBNW/uX/V2iqoR9DOGj0xRfeJK9AmmiG2q6YX2DCaJ8utzTGtI3jVqeWQR71ql
	SuH5rXp+fHIBPDiMg8roVmJg7xJXwaA1Stazraws1vyPZdbvQ5gTdPjfGD+FVTUJXB8Nj8CLqw0
	Aadrli9IRRTI4STouzeG/H7p9iL4//omIepYUdNrSIyQUz+LGMyn+UG44RQ1kemyVarbjtJr7R9
	ZyFf8z0eSokD0+S9nSgzBpmTqHezu3DdjUoAze3OHpkTk452b3ohELU3UO9DYxIrSbq6whLfbQZ
	9kZNFdvzjQa1brTQD2aeB8lrqnj9szY5pSTeVRdN8bop5cOA9AuVWCRABtGy19NPM7Q2Ou3bno+
	Ym0njUB8Ti1n6C3a6HtlqaWC0AB2jm5cyKYUOw=
X-Received: by 2002:a05:6a00:c1d3:10b0:8e9:3457:4b33 with SMTP id d2e1a72fcca58-8f274c09ba1mr20437590b3a.1.1798481434117;
        Mon, 28 Dec 2026 10:10:34 -0800 (PST)
X-Received: by 2002:a05:6a00:c1d3:10b0:8e9:3457:4b33 with SMTP id d2e1a72fcca58-8f274c09ba1mr20437567b3a.1.1798481433590;
        Mon, 28 Dec 2026 10:10:33 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm20718619b3a.31.2026.12.28.10.10.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:10:33 -0800 (PST)
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 23:39:59 +0530
Subject: [PATCH v3] usb: typec: mux: gpio-sbu: Enable optional vcc supply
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
Message-Id: <20261228-gpio_sbu_vcc-v3-1-cbc0fb2e6199@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPalMmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3fSCzPz44qTS+LLkZF3jRANLA1MjY5PUZCMloJaCotS0zAqwcdG
 xtbUAAQ4Fal4AAAA=
X-Change-ID: 20261228-gpio_sbu_vcc-3a0905234ec2
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798481430; l=2622;
 i=vishnu.saini@oss.qualcomm.com; s=20251113; h=from:subject:message-id;
 bh=4zst3XYuGatQ7PpfTJ6gmi2NWBgUDTB++OQb4fUNRMw=;
 b=gxGKKVBuNaDAwyOk8UxjhzN27s5Xt1T9m+utgIRusbE/u1TOk4+5zDaz/qEzfcVaDpdxZ1Iqb
 dv+ZYDjOL3XDrdRNI48grWCNygcZKC2dgX+hwl9WAUHGYPpTeFX1E8u
X-Developer-Key: i=vishnu.saini@oss.qualcomm.com; a=ed25519;
 pk=8hlXlF8j/3GeOaDK3w2LYhkv9FanCQru0c7kRH/It7k=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MSBTYWx0ZWRfX816Wo8VdsweQ
 5p4KKxWZ26TuHWD24j3GvaWx6Zz7ZwEnrRCsYT8fcqDqeENCi0aVH0p0as293yH2ChFSPM3Y8XL
 XD4N2IJQKAG8W+xictPaJOVPrKCpsy4=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b32a61b cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8 a=qUEkrepR6zoWEfxxVHoA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: GkCCBoauT5wz5-NS7I3exXpkIhqQqRWb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MSBTYWx0ZWRfX7WmViEnJijj4
 Mz6fwnOTknMytrb0S7QLEPA2umX7B8pa+0+ew2E4HAPjUQ+l4sxIpu3T2p+Pgz06D7X38tIQCi2
 EO/Ccr8UKJbZ8Vo/fTN9hPWEGCBM0A7QhfnCa7OgF/L2TRdVKY4YXxELPi3KrAtpvio0DnMifPT
 0URKAJkpXOJfFgluCLYina/6hgbvxnRMVYoLAC7WQZ4CGQ1Lk1S56PvH6L72gusqonGp7VairP8
 wqHRcau4bHiahFjmBJi6nIDHifxqJ3TvCjLh+H64BNWR+BfiuUzxSulhROmAiqoDmbHIYXwu7VR
 jJSgaOK40c1yvHA8fIQ6pNlO9ukl3QZuy9NXZ08pfNGEQC4B2TINGeFzHr+ueJ0UADkMprq76Sz
 J9CNQbZQavdyQ3lcbdcWv7WbxCEmr4hDYx4dyz7iYfLM2macR3xtJuXRXYC6MA7yl95ncQWZXp4
 DuPEv+ap9403JDhmPtQ==
X-Proofpoint-GUID: GkCCBoauT5wz5-NS7I3exXpkIhqQqRWb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280071

Some GPIO-controlled SBU muxes need their supply to be enabled before
the AUX path can be switched reliably. One such platform is Qualcomm
Eliza EVK, which uses an onsemi FSUSB43L10X mux.

Enable an optional vcc regulator during probe so boards that describe a
vcc-supply can power the mux before registering the Type-C switch and
mux devices. Keep existing designs without a vcc-supply property working
by treating the missing optional supply as success.

Return probe errors other than the absent optional supply so deferred
probe and regulator failures are still reported.

Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
This patch was split out of the "Enable DisplayPort over USB Type-C on
Qualcomm Eliza EVK" series, as requested in review. The Eliza EVK
devicetree patch that uses vcc-supply on the gpio-sbu-mux node is now
sent separately to the Qualcomm tree.
---
Changes in v3:
- Split out of the Eliza EVK DisplayPort series; this is now a
  standalone USB patch (Krzysztof)
- Collect Reviewed-by from Heikki
- Link to v2: https://lore.kernel.org/r/20261127-eliza_evk_display-v2-2-e4223634aa2c@oss.qualcomm.com
---
 drivers/usb/typec/mux/gpio-sbu-mux.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/typec/mux/gpio-sbu-mux.c b/drivers/usb/typec/mux/gpio-sbu-mux.c
index 8a8aa7470df4..7aad3f738a5a 100644
--- a/drivers/usb/typec/mux/gpio-sbu-mux.c
+++ b/drivers/usb/typec/mux/gpio-sbu-mux.c
@@ -8,6 +8,7 @@
 #include <linux/mutex.h>
 #include <linux/gpio/consumer.h>
 #include <linux/platform_device.h>
+#include <linux/regulator/consumer.h>
 #include <linux/usb/typec_dp.h>
 #include <linux/usb/typec_mux.h>
 
@@ -104,6 +105,7 @@ static int gpio_sbu_mux_probe(struct platform_device *pdev)
 	struct typec_mux_desc mux_desc = { };
 	struct device *dev = &pdev->dev;
 	struct gpio_sbu_mux *sbu_mux;
+	int ret;
 
 	sbu_mux = devm_kzalloc_obj(dev, *sbu_mux);
 	if (!sbu_mux)
@@ -111,6 +113,10 @@ static int gpio_sbu_mux_probe(struct platform_device *pdev)
 
 	mutex_init(&sbu_mux->lock);
 
+	ret = devm_regulator_get_enable_optional(dev, "vcc");
+	if (ret && ret != -ENODEV)
+		return dev_err_probe(dev, ret, "failed to enable vcc supply\n");
+
 	sbu_mux->enable_gpio = devm_gpiod_get_optional(dev, "enable",
 						       GPIOD_OUT_LOW);
 	if (IS_ERR(sbu_mux->enable_gpio))

---
base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
change-id: 20261228-gpio_sbu_vcc-3a0905234ec2

Best regards,
-- 
Vishnu Saini <vishnu.saini@oss.qualcomm.com>

