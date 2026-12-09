Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826155;
	b=zVXzB5HS+DsbO4KAhBedQbxM2/JxtSZVq4ELXnnD4JJdTo4ni2NV74nxVxOYbF75w0Gd
	 3sGSSKZ/BODP22fKf5Dw12HKWvg4zFaXEXCT3j7miCLy2scLl0DQjLZmCdN60SkdPNch2
	 cfNGm9WpWF2YOgHsJ33MDUnncqpx9qwAR+OpIFgRpRskccGYpyKm6JYAAyIKAz0SgPhkj
	 H56FrEx96jHhJozTlw4P8Mb16tsXOK8yNROq91Y3yGRnz7wPna3JoBXU4tIFetzYCorS+
	 8J8bOXLbbKUav3rrSEtHrSHRhCDhqpg5cQT1jfA6XrxQGjwqhfLFBM4WsWq3fi7N/Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oqk+FHjJ3L1dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=;
	b=5DNkn1xy8YXH3hObDpph4tVodUcpEjAezOgtacxoDDLJGIgwG+7XeXqwx2kzAPf2JnNx
	 EV9bU/xXz0ei9eoOeqoh18MCGXtlaP88XpZ2cOdceUx1d2lRZh48qgoTHh2JSH7gfo2z+
	 KwU+Td136kH3xkBdvjl8mEO2bW+0SmkbYX63AmB6mXpyDcF02yAko6J2PbFZoc+O3dT3g
	 Gak8rciOzev7syE4CAJStStn+OVfFotbGRxtiUQmt1EerR/h0QgyMU+FY74Pm0m4W7v4X
	 MqVrCBUtQC4JiZ/+VYhvUFz3RwopqQCJlatV/Y6pBZ1BkmjW57qIkYGpMGSmfp4dMNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpdvXvow;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDo14HOq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950A2606A691
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 950A2606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpdvXvow;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDo14HOq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGWG2019508
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 14:22:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=oqk+FHjJ3L1
	dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=; b=ZpdvXvowDFIQ7HkjF8lO7iayqUB
	ePf2xbqryAqtTIQY1Kybkx8QrV0aGkN/n0fKW1tCCrf0LeXGgLSGoGYXCh5ITlS/
	re9CTtlkSVQuSEeMxCGxx9yCk2byl5CgS5Fd3T+PU1+SK0q30BPgVqNaU1dIKeFA
	6Y5MPnOc49g/4gtIEzlxB9wRlLG1nKrMZ7aoEC3KYgzZZTlwp0K8agRDgRRCwMeM
	fmYX5+/uos/Ilcw9+klRK0NuSj+M5Mxrhg4Q5GsU+BAMObjF6b/FHFsznJedLigv
	ObhziTEAnj57zlbL/TDtkWOg8lE5spHhGrFp5ynksBL0NhqPY4aGKZF8PUA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn803c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 14:22:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04580de55so6233605ad.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 06:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826153; x=1797430953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqk+FHjJ3L1dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=;
        b=YDo14HOqOq3msmm7Ryk71VTWkeuFENmmwwDSZwvxuuksVmbhPQILlFgj3XbWtipkN6
         TXqmnrnz5qaLZTYPVQrDIh2hTeq/FVCvpA6iRrzvt5h9kgkcxWPp1A8wjOFrHIeDf3oc
         RhyHMlij5im0HKUYrXV4XMI0QyzrLCxtRbpeWTJ7k4U/qQiUE37i0xnLV/IoKPzHgME1
         QkQH4yMNxGIYl4/dYI/25ch6Z/L+lsPTNxDvs8UYJZq1cd4DDTQIu9ZBtXRlaquBk1Ur
         WM8F+8qgnr/Lqf0fUGsmlxkvkNPsYYLc1I4Kay3pIVF2IrBI11Yu7dvhvlNmGmLa99mw
         NwwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826153; x=1797430953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oqk+FHjJ3L1dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=;
        b=17PeBKEPE9WD749DRJ+feZenn1dRqQobHH6UbRZJwvIEcNcsd3cmn7CySVfRIUkwKr
         RHWa2CVSBx7h6KCLPyEUeXugcLmKm5QTAK4+Gez4T4GazY9wEvGqMUOlbhEge/9zUFT7
         OYS8kyj9ZDyrNH+ignjHQWwoDtE76Ju8h4D/AFx/iFavhk4ik6A74XZ5HFmAEA04eSXw
         iMrwI0GLFq7OeUWV0fURkbYM4DZYC5/tf2ScfhYZK7Om4ClZ9IBVRMlUmyM6xHpCCrYK
         O4pLDWc4YsWuOz1rffg8NmOEFsz/JATpDztmx3nUkHPPlj+a4XJVlvYWAGyYC1IXSNmA
         D+fQ==
X-Gm-Message-State: AB4q+uGHI3V55O0KtWpSXbYAPTD6E5sB5C+zamMhKkViXVCN/3DQRYDt
	6MAj6Q6Vtl5Ce2sEWIpgaOAeGvBsUnvCpGbN+tdj/aFZIZjP+3whGbC0hHcxPH4hjt/IilWrva1
	USO+2SJw4FB19BspKA6/uw62S+kQuV5w4mKPbeZuK5cDrY1Ci8ScLqy7jvxnvgW0=
X-Gm-Gg: AZFdTZd98WSCJ1EgoHxt6vxy3YdmhqQBjWEW8CXKn+Adsh5BXPDg/lyIM81twsnf8lr
	64BEoOVdVUFyMxaLq5zOCPGBgEQ6R8fENO4nwj0pPjKN/9V5YJ70MAPTWvBclAQLuB1DLZgnSUz
	3GOjkOYhWNNSPaJN/JalyiJUL10EY1It6F4KWG6+g/1bq4/vD+XDzIuzGw02xB+Qm0QGVw2s9d2
	r/bmsGnPeThLjV16kSMKkziJPKZU42Gz/cwyNfzxwwjDuFsrs0tnTGo8rnFF5OTdm8ZiF7u7Kyw
	Thmo7jfmio/pM2GwWDAHKNjKQOFpZBzbIlYb/N/jQOq1bl5s36WevUdo+LhoKiRG7fYPNYQXrEj
	RuCYyCWZr/UQBtZiekCZKifc/GsAUNHWyv7zi8yBpivdsRvA6O+4Ih8AMO2koT5n8Or/SXcFi9c
	iQLzXuow==
X-Received: by 2002:a17:902:ebcd:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f42c33e61dmr30489805ad.8.1796826152659;
        Wed, 09 Dec 2026 06:22:32 -0800 (PST)
X-Received: by 2002:a17:902:ebcd:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f42c33e61dmr30489405ad.8.1796826152212;
        Wed, 09 Dec 2026 06:22:32 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:31 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 7/7] usb: dwc3: qcom: Enable VBUS override at probe for default peripheral role
Date: Wed,  9 Dec 2026 19:51:52 +0530
Message-Id: <20261209142152.3389756-8-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-GUID: oXkIv_EbOHONkuFn03V5DXtusyIvihs8
X-Proofpoint-ORIG-GUID: oXkIv_EbOHONkuFn03V5DXtusyIvihs8
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b196429 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=6vjEpHyq_EskaYpSVAcA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX3HRptwcBelcs
 T1b6YsKz+T5pFP5lxuBj3aGeI+a+OD9HvSYtTHDZekHX34UOE6RDz8WUpKP0PlnWxdu5syeqUt0
 d6lBQxYC73jm5QmPtGx2XMPtMvsJDVU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX71J8hh+a7Uuj
 ITeV1F1l+YAkYJLMe0ZfkbX0GA4iyAA5neByDjq0zhba9zrGKebNfbi5Dwr/nM0UFcV+CPPxZqr
 gRwQo6E5HBU8A835K6vx9gxRIks4WbVUMB95928I/lqW2pOAExhQgTOTBCE5C17PjsmgDKXFL+z
 CLRGQ7p7TWM8tZA+aOA9TEdDAeDacD1u3ZIVLbn5aSbY7SetQJM5L2odlilQFYX3pv6kxT5a/uA
 m37gHdgoV+b2OISdrAJS5SvJsbmbxRarHxapqf0rp19NezvN6ipeWt+324hqfFf67Y7D1dbo2N4
 1HZ+OZV+s1y+EWBtGFbqZmEomt62144HmfxDrI4kagKxv/cuGJ2p29dOqmdE23/nTaSlOuVsWO8
 D+wE+HJ+zjgND1CH7ieHq2nhx4IuRnw6SQqQ5xeyog+TBRgqvQKouCXEeUCGdLkGw4wBONRoM2f
 wsFZksATn6gFAluPihg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

When the controller is in OTG mode with usb-role-switch and
role-switch-default-mode set to peripheral, the role notifier never sees
a transition at probe, so the QSCRATCH VBUS override is not programmed
and the device never gets a session-valid indication.

Enable the VBUS override once at probe, after the initial role has been
determined, whenever that role is USB_ROLE_DEVICE. This also covers the
dr_mode = "peripheral" case, which previously programmed the override on
its own.

Validated on SA8255P with an HS host attached: 20 unbind/bind and 20
suspend/resume iterations completed with no failures.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index fa4a410ab7e7..61fd2eaaceef 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -1037,7 +1037,6 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 		qcom->current_role = USB_ROLE_HOST;
 	} else if (qcom->mode == USB_DR_MODE_PERIPHERAL) {
 		qcom->current_role = USB_ROLE_DEVICE;
-		dwc3_qcom_vbus_override_enable(qcom, true);
 	} else {
 		if ((device_property_read_bool(dev, "usb-role-switch")) &&
 		    (usb_get_role_switch_default_mode(dev) == USB_DR_MODE_HOST))
@@ -1046,6 +1045,10 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 			qcom->current_role = USB_ROLE_DEVICE;
 	}
 
+	/* Force the VBUS valid indication to the PHYs in device mode */
+	if (qcom->current_role == USB_ROLE_DEVICE)
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
 
 	qcom->dwc.dev = dev;
-- 
2.34.1

