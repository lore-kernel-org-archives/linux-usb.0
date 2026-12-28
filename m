Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465919;
	b=frlr6qpF4QPAHAdNRnoo9F1JqGqKrt5UvdTHbPaR9wAktPoYRUEYv71cnYpipkl4PkS/
	 JzoX47GxSQqr8wzLFDxO9EMuxd26t9diyU6T/D0wf0pp/7JUV8ltNOQu+U4UGDwC7SEvC
	 zmw+FJThCZd/sOelXFzfE2Fn/Za0g/p3jHNccuMHzIJrj9YtiUdSfc9u8tT0LoeGUhlbv
	 N90XZrCM5ihSWhLLJ98ZDQ8NJ68Gd2DilhAt0Aniw++gHemm2gPlNzF1qSx8r99n2Oty5
	 y6QZDyoGs7Pl05/XvQGWMhpknO7OvYgtjUSxuojRropj/1/KZmDuH3vuPi/4awi/HgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UlKjGYPi1670pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=;
	b=kxWJGSvLdku2dB7GeLC2YBDnLAmY4x29XotWWyZDJZih/JCq37iMzqmslvOwxvyvqAJf
	 TbZkEynHQFVbyleZrWHBgjtEVJFlM6yaDOn7p9RHfZ2MxziYbsmxc2eE7SQH2qVoX3W6c
	 XPdSpy2FO/72AESYUh/0wHdUGRChKbj2KLRkqkBFH2rOf8ogLbt/mMFXLNqpQAsT4+I9G
	 2QDwXDBGyJW2AlYQ4HEBOOWt17h0FdSmUZ5k87quhy55CD6I5EzaQxAcSHoxlcKQjfDwt
	 Q/iXOqB+eE38EBR3WNLmglJ9qhxnHkJ1iYMCqLzdkKG8bI2wS7UpCcPITQOP5JPr1NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5GRrvoM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkyMrO+n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9AF606A682
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9AF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5GRrvoM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkyMrO+n
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBplpr085607
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UlKjGYPi167
	0pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=; b=I5GRrvoMdGV5544OAGR26dAS5H9
	VBSqYqHrdifM6/r2ogYlx9CBbwZ2+ycYpr2XGLDwlCUgUq1QjpltexfSEe4lrW5L
	/BZb3Owt3wQOUHGz7lAnbK5q1UVJRhkn5LhusAeXa8ocA4xKSVaBuiArmC86mQv8
	ws/B54LVYSmipUzhqa/HlRR94GmIEBu0OGj+ufBC+x9IiY/0XB15ypFevKkBIxyi
	gAJRlBoFuWStCga1+d1G3iqhJQtOuYkfaxYDXEWoKQygBNHg89tHwrfqQlrqa4Yx
	0Sx4IY3uxwGmQVDyoXznOwSFHLbMh+Wa22l1c8YlZnimMvQ8SDlgdlr4XyQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh5dyc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:57 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1b324c797so3333657a12.2
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 05:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465916; x=1799070716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlKjGYPi1670pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=;
        b=CkyMrO+nnFrqAaPjn6F9bfFT2haj7oyPIiZ0h3z5YpYe7K5w7U9FuXTNgAdRWPSuQJ
         3GNSy94W2lZEAf5KnNjMAVmUYMsNmIOdfwoDOGq5ksS4OP9am9dtxQZhor57an//3p7z
         sJz0cF8Mg3Dte7QZL2YfrIUuYcIhbNA2tiQNPVcoBmsBNrmWVmLchk9UgBxEOxEvgoop
         KJyhhCLi402eH47zr5Ma+/M79gnkqHtG2Gvb3QT65DzkglqYCZ1UL4Kgr3yNWpAK+zPg
         nnBldY0/kuItniuFrA1FTKZEprptY/UcsLe+iuh7geJCENjRPF+ba+dvNOU5uu/Vlcsg
         sePA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465916; x=1799070716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlKjGYPi1670pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=;
        b=ghkt0hg+Kmfgj78O6p6Jje4mGQ3LnMaTLWI5pLbt4+dlh/auT+ikaEXt7vzjppM0u9
         1SmvsayHsQOaj6NE2S2gvyBepg/QkYqBgG9ZJaxVnVV+STnhBhMzOyPpHSOQGBMTZgt8
         56TC+20Z07vpWXE+oXIbEHfOZY8TegS+L2Q85nhSfgXRZnKwz7M00ff9qRsqhOaRy7zh
         tWq1leR3aRMm1oo2rbv1lFmtof/6RBQKQ/IDK0Est2NLb+S/36gO4iE5nvKwbIOwx1US
         /hd8BIIIje+db6wicUkhgHNqs8w+FsEeIEevqz+BKJn1LAmNRD+1CaDowvvmCfuBA2TN
         ev1w==
X-Gm-Message-State: AB4q+uFWyruYs/oMhXsNY937cL2q3zLeLUqqVqWzgkmd21wNOPRmSoVo
	gzOZzlsWOjtJogHLx9oOe8cvVJlxN0qEWTYiXBKHcSNNXBCKtbD3561xgpUy3db4H2U+qnuWdOM
	47ABsYs8h9zO218QmvWVI2Dt6qhgdsAU+RzaRnPnO6+GBUysxwR1zXYj1c8lGFb4=
X-Gm-Gg: AZFdTZes5andgdBL9JtTOGdsszLEC477R8AOVoeyvOrVKdh4uUUPowPxQPxMtRsh+90
	jgFmBZKCu8dd77NX7a2TR7LO0aS9wL09hRazITv8pzc8MWmvV3/LfWBdYC74R3446aW04hGhVaz
	+s+eG14fIo4Nb4PLLu0l5GoJKEcK+E2W0gD5/w6JRjubLRKOyk6el7j3Vm4ciGHFkJDi9vu0lAs
	7yK19oLHR/W6Q4OtehGuXLwXqdCDikE7DOuZqHpqVSxI3dAOUvrJO4siegw05vP3S2h8NQ/2VSS
	/6rQ4jg6XfLN+tNG2x227olT0Cw8kRSmbB3YI5GJR3tL6iWncWBVGhNip57hEoglqQ/CQ3aJwNb
	kxV9d0epbIQzsHZl5/xxL2bG/Bibpx06cujsFG3KWPoNq2eZ5YnqNeX3EFRw16vrmY1LceJr/PR
	NAsoqAE57xis61FHQ=
X-Received: by 2002:a17:90b:5287:b0:3bb:c456:a8c3 with SMTP id 98e67ed59e1d1-3bbc456b1acmr13810846a91.47.1798465916289;
        Mon, 28 Dec 2026 05:51:56 -0800 (PST)
X-Received: by 2002:a17:90b:5287:b0:3bb:c456:a8c3 with SMTP id 98e67ed59e1d1-3bbc456b1acmr13810829a91.47.1798465915784;
        Mon, 28 Dec 2026 05:51:55 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:55 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v7 6/6] usb: dwc3: qcom: Enable VBUS override at probe for default peripheral role
Date: Mon, 28 Dec 2026 19:21:15 +0530
Message-Id: <20261228135115.2721732-7-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX6qst5Ax7Brx5
 ooF5lFN2HT+vLvMuuwFI73N9LBC5krq2D3Nrf7nkN6nNgxjoXTjybugf3ArMgC+YN5m5honCA8o
 rw3gRTvIs82O9aF/JJ0Bq3dizLWlWjMqSWX85b+SSXtE8QziB2T8srMigcw8+aM2TKkYzOSOuFm
 CjaPBZGzbF6/XuRPGjtpNoRdhvibXjiqmbBnz2qNX9whdiAhIRF55nmyu4igeAg6QqjBczMBExU
 Cl0ojiiq92XSmvreylvUQkUgDVFsgfkbCgn/C/xSPnj73MctdJA4Sm6y9ub56T0yw5/Nn/EX8bV
 Pjsrht9a4P6GjhzlwXeaO59WBXTFi7KrNOCRB3Y3MujDJSExwuqUnxEfA6ZY2MoG2jpd7NMGRkP
 glujucyq6U3vs1b4siBLFnfVS0FOzhYpKwVe/1L9Zdp/CGWn8VZGwM+K8gbn+4R7TVqxA9Altbf
 Kw+ma0E+60CQPRPsRTw==
X-Proofpoint-ORIG-GUID: V6WkaCp4Di7az1l467Bcdsxdkhzp8vDF
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b32697d cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=IuH4hWJJPPFG7NThT2EA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX4xlismLE14TE
 haPOcm0t+BvOi0xZ8uw7Ks4dd9bmWdcItalSo9V3W/rqf4IHCKe9SOD9MWUrcEP/p4uSw7VtKWZ
 MABvdqmfk9IlvdEyXSnm2oRCIewSuKE=
X-Proofpoint-GUID: V6WkaCp4Di7az1l467Bcdsxdkhzp8vDF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

When the controller is in OTG mode with usb-role-switch and the initial
role is peripheral (role-switch-default-mode set to peripheral, or not
set), the role notifier never sees a transition at probe, so the
QSCRATCH VBUS override is not programmed until the gadget is started,
and the device gets no session-valid indication before that.

Enable the VBUS override once at probe, after the initial role has been
determined, when that role is USB_ROLE_DEVICE and either dr_mode is
"peripheral" or a usb-role-switch owns the role. This also covers the
dr_mode = "peripheral" case, which previously programmed the override on
its own, and shares the condition with the system resume restore. As
with the restore, it is skipped when the core is built host-only
(CONFIG_USB_DWC3_HOST), even for dr_mode = "peripheral". In OTG
mode without a role switch, for example when the role comes from extcon,
the real initial role is only known to the dwc3 core and this driver is
not notified, so the override is left off at probe as before; it is set
when the gadget starts.

Validated on SA8255P with an HS host attached: 20 unbind/bind and 20
suspend/resume iterations completed with no failures.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 91f4d638b0b0..1dc03be01379 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -1137,7 +1137,6 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 		qcom->current_role = USB_ROLE_HOST;
 	} else if (qcom->mode == USB_DR_MODE_PERIPHERAL) {
 		qcom->current_role = USB_ROLE_DEVICE;
-		dwc3_qcom_vbus_override_enable(qcom, true);
 	} else {
 		if ((device_property_read_bool(dev, "usb-role-switch")) &&
 		    (usb_get_role_switch_default_mode(dev) == USB_DR_MODE_HOST))
@@ -1146,6 +1145,15 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 			qcom->current_role = USB_ROLE_DEVICE;
 	}
 
+	/*
+	 * Force the VBUS valid indication to the PHYs in device mode. With
+	 * extcon, the initial state is applied inside dwc3_core_probe()
+	 * without notifying this driver, so in OTG mode the override is not
+	 * set up here unless a role switch owns the role.
+	 */
+	if (dwc3_qcom_vbus_override_wanted(qcom))
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
 
 	qcom->dwc.dev = dev;
-- 
2.34.1

