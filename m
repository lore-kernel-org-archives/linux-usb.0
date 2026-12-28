Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465892;
	b=XqKkfVk31Ff6rnlnq33/FKWEjrpc7gIDGlMJYRBJtmaVTN1nlXhj+hlak6oC46gLpzC/
	 ses06ImMYKhm2VASrJfYEU3JZBMczPRxqgYy1l4zKwNXwblG2a9AILW1B56blM0WI1bbm
	 ElyorBogBivQnuhwFK35XDEhOIBhGZf1LGERcphG/wgIgBqFWM4BlH7AW1bAkXAKiJlLw
	 0VT5jsOgRoxnc2UJcCHtxovodpvygE1YAgIYHAT0XoNWYmyqeynGo1ibLVojuTwQTNYzD
	 OIk1Ev34OLjB+ypjvOG7QFTgJeW8rTH49aw9IDS/KHI143d4JkG4zFg06hXCcoiCegQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CVOuhftW0AA/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=;
	b=B6ZWurrApjtMhKQlbsK+JNkMMUFY3KqHpGyoP6Rv52SIGOPLQ2s4YbWN86/J7FBSUiK1
	 urVw5LB1QlVK1nBRrfkWEyGgjYz+0Qbhugqs43gFDoQ1aAnb5Wsyr5Ypld1AZOpGztY/N
	 nMS5IkPnkoiZhWjOyCr63KwB5IegQtAH4+EQT4qDLbelRV465ESMfsMduxElqCilZKhA9
	 zM60jrMXm0I5tiK+raRuRyQMcRA1rEblciKYibrkt+o/S4uJAip0TdwTjy6Ekph2pcKW2
	 62WLBC17YuU8Q8t9GihWWfGipl5yh5IwHZkfua66jYF+AYJalwcwbu8c1hibHe8eieQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXGtxnYZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DKWv6UeO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34030606A686
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34030606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXGtxnYZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DKWv6UeO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBr7R81911525
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CVOuhftW0AA
	/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=; b=aXGtxnYZyP8KwoKXkERHwCKnMC/
	E5BEHYgo0z4rODmx6n9CfCUD/KrvzcgiSNbM4kRWNKH4m9XZEQIBBfGW4jXWjPNF
	b0mBsa44oiMFmnCMZOe+wDpy5eQ577IO1x2pj1eEmSBEGhMLFoUnf1wdEHV3T+Oj
	VVHvGwzsQcpRnqH6f/JQMIYuUQmH477MM4K2XcnLoxe0Vcjcq3b4SHHLArs3pKOI
	C51SR6rPvDgHPRWR9cC90KW034WX4uyYf6vEoH+PRASbSdzC3xKSxK6Ew+Eyf+vZ
	C/FjxDxv/B1g9Ln9V0+jwghFGQ/3KLLWKZt4gFoYakUL0D9RTNQXcvW4A9g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfnat2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:30 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso5057520a91.3
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 05:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465890; x=1799070690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CVOuhftW0AA/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=;
        b=DKWv6UeOkKokyR5EpMA/EKIHUvYs1RUosOyxMSDNoaSKpQGhPebkBXPD6HPM9AlGzi
         tr1uzwq/SNlNEzyBjvx/ElWF420dF9KOmxfk29/VQCEuPH4ElUffGybqYrphBREJevla
         6RlWnQcW0RWblhXYT2mbfhuoGQbJGfW7KdAVMTqfYLu5Q0suZEgjoya/qShVNIpN0OiX
         TRtBC7e7zg7QT+f1UaoViFoyFqHFHEJ1MgCnwcIty37IreCK0TUMzAOcgnwK6pSWeOmr
         imh4oBQtnt0wSjkeWWxy3uRp2IU7Iu3SCYZNzUegIUAcmob6dgCpUUjVFOA3lwVfZlXo
         7nlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465890; x=1799070690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CVOuhftW0AA/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=;
        b=MyaWyLgtl8+GYExeGiC+0YJ1ToGiqKynPq6cHVr4rWtNGWBhC7iO10PBtik1xwwoFR
         hpG+Fi6lDhnauagE8Mt1+3DiNSrD0S8DYMXw/6PrS3eTTWeZsstofRkkUlpcnfCtslxD
         DmiLRBJqJr/hYd7WtMzFUBFp2DZOX4vakxR6nMw4fCof3oNUiMCqMutpt2eS7FoKKGS8
         2TTVbukT0kW1A63BOjscpDu3lptc2SNRIFsxVQQLQzylMHfU3DawLso9j4lWadUW1c0J
         Oy4mWL3OXH5TrowX5J6k3W2M6PEj0ma3pj0k2Gryo33CGoLBH6MblnJP52J/Py0XgD8W
         9Nkg==
X-Gm-Message-State: AB4q+uEL1XtT/KvWJ3A0IgP9Qs1s0v7K/2x3IY8wgp+UqNQgwPO8jnRE
	++Adhcf1JLkvyMvkp0Z5yTs42jTjbSqW4SXP9SVRyOaSqwJgBcIU3X67MeeKbfKsX3ltDk5WYTR
	pbR92FGMMjpY/2/1B/mY4YLKvwLT7WAYXMb2/3W4wVbEKmRlOUDUVzcjbJlbw3zM=
X-Gm-Gg: AZFdTZe+7pKmtqVmSCxP7YiwZn/cgG2g2Z3Y30/v071f1H3omImmzWUqtLx7ElBK4cI
	EUEH+vw+QNa9qGZd8xEZvt8a4IQIbMRBZzzR+MtnaOryygoOuVH2bkQ5iI7mPQnw1+dT440TsIR
	aucr197DKSSkUqutBCzQTd9IGtrIOLNlD3+S9+6UGO+tssIFpZnvk6NMJkNt2PKmQU+8kF1Y1Vd
	XaMnfX938rpWfDawQrbTEQqyy0TLVnB9mNf+2MknpAjqHKMNIEbZbp/BdsbDXLHFJl8nGN/UL4i
	sxmD+OCMV7HTAkJQ4931GalRXNvuY+rENWJy4fbyYCWT4bBapgf1Y4PFaRNSMlO3ydsKFYkDQzQ
	X+xoVNsQ4Nf06aH0W0cD9eH9GEtDKjRJ5yON0/sQPDXC40EMIdTUNCce0lsWVkq6fIYttCBGeyG
	cBQEfO1RBPkiKUYvw=
X-Received: by 2002:a17:90b:3b8e:b0:3b8:ade8:7e33 with SMTP id 98e67ed59e1d1-3bbbb48d154mr16030996a91.26.1798465889642;
        Mon, 28 Dec 2026 05:51:29 -0800 (PST)
X-Received: by 2002:a17:90b:3b8e:b0:3b8:ade8:7e33 with SMTP id 98e67ed59e1d1-3bbbb48d154mr16030971a91.26.1798465889118;
        Mon, 28 Dec 2026 05:51:29 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:28 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v7 1/6] usb: dwc3: qcom: Keep wakeup IRQ enable/disable balanced on failed resume
Date: Mon, 28 Dec 2026 19:21:10 +0530
Message-Id: <20261228135115.2721732-2-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX2U4y15TndMWk
 1XKzwIbcTMpt1UGsW1rJekUMTIyA3zmUhrXbN75G4UG+NY/6R24KtajY81XVPWlV+S0HxeySVek
 UFgiwFi0Pn19BfAQcoOOperZdAL3HctM86l/WVVvpC9IZ/cXyx+tGlJAHDleYLOKmYiSgb13ED2
 R8LogLPp94DQFiqFBWaZOLdZodQf2wbr0/rLeLDxU9Qah/C+BIPcCIfGclze+hX51FeieBuQ2Ls
 7MBIJ2MQFrAjv7LNHqRKseujbZm2h18VVPyiEWNyQ9PyXRNx0DWjwCBilJvs5dK/af9pJNLNF5J
 6XfYTN9Zqz+no1GM5x8Ikq6rvle4WSiABtWHcK7RbvAbkeIEZyk4kkPTMZRSkSVAPbDdZi4uqYn
 9dXlLtj9z4j/GwQyU72ZUPE4ZVB/N+L6hBIP8KwLj3/h2VAogRDStyfBu6S5QMKaBAU/S7HGpGf
 1oUXPdFF18Dh65A0uUQ==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b326962 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=zjLylsKXzqFT3lpEvI8A:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: u1XAZPMlX-w3D6ilfGtH3iQwn_6meCsw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX3gPHmHezHXV9
 FbPRioSIukhsQ2dZ5+wZMVZKaEDZb2GIiCEmTQgDUlsW83ATYHxqvvAX4wugqGG2ULDF0mOMuoL
 f4bS2sSJaMJJ3KV24xiBr/+qslPV/Ns=
X-Proofpoint-ORIG-GUID: u1XAZPMlX-w3D6ilfGtH3iQwn_6meCsw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

dwc3_qcom_resume() disables the wakeup interrupts before enabling the
clocks. If clk_bulk_prepare_enable() fails, it returns with them
disabled. The next suspend returns early on is_suspended without
re-enabling them, and the next resume disables them again, so every
failed resume leaves the disable depth one level deeper and host-mode
wakeup is lost for good.

Re-enabling them on the error path is not safe either: the
level-triggered ss_phy interrupt can stay asserted, and the handler
can't make progress while the controller is not resumed, so it would
fire continuously.

Track whether the wakeup interrupts are armed and make enabling and
disabling them idempotent. A failed resume now leaves them disarmed and
balanced. They stay disarmed until a later resume succeeds, after which
the next suspend arms them again.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index d9f7bfcdc0cd..d17bdb218c97 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -83,6 +83,7 @@ struct dwc3_qcom {
 	enum usb_dr_mode	mode;
 	bool			is_suspended;
 	bool			pm_suspended;
+	bool			wakeup_irqs_armed;
 	struct icc_path		*icc_path_ddr;
 	struct icc_path		*icc_path_apps;
 
@@ -345,16 +346,26 @@ static void dwc3_qcom_disable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (!qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_disable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = false;
 }
 
 static void dwc3_qcom_enable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_enable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = true;
 }
 
 /*
@@ -426,6 +437,11 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	/*
+	 * If a later step fails, the wakeup interrupts stay disarmed, as a
+	 * level-triggered wakeup line could otherwise keep firing while the
+	 * controller can't be resumed.
+	 */
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 
-- 
2.34.1

