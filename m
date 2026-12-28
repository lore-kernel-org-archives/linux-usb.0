Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465908;
	b=XGPLYZy8MYXXuv4A3CWnR+XgB4JdcMiYKEZO12QfKHE8jPBwLo8fbZ83nEIhQn0iOmxp
	 93HYlzOQprnFCfDdsyLABYkIaT02mQjMm/JvDNfEOhMrGopIc79tb3XfQ+EQXCbGMr0rB
	 +BS/KAmyhppmLhTL8IqupkUFFmqGge0iDx/KqJQ0lI1sMIrp7+JWMEuD9M3MDWvm+rBf7
	 jULPtmrrABocUH9Ya8WLAeeXLpcl9G1fzKbpr3P4lxiL/GPIVjWx9JS1jynXwHpVuyv4q
	 BsdAqFqKRTe0e8rn3CY7xwsm6LAFD6UtKr96qL//AMaCQBF1C6ioERXx7cvq4Q45e/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VZQWsayO7f5ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=;
	b=oud1mCU8B0Mc074Q3qOZ6lOUiake9NNRORCvG77aV6JG1tr7y8tiBYyvsyhxNlE10giH
	 LFEiwIj/LdEhW7ozVZ9gExSkaUhCbgD3myuElJ48/gbudwHDsKXpVp0axN7rrFmORvVb2
	 0cQux/4h4YmnhmBzOeU6UCaoLR+r5hKUQV0YZUlnmoJ5CvMV7pGBcbuOVnzfqWUQktGWL
	 jpS9K7Pe42SLxq9M3mYmqxDO8Q9QQyguK3QUdxwutZFDPgxvTTUKbP8jCaZgf+pm5mahN
	 d3F3hd7Q7Szp5k9ZGbP2dmpeRyYfaHdYFMPLE43+cRADBIdFc/k+7nQFTpiC31zIjkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GvvpLzBR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2qZ+0B6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E3C606A69C
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E3C606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GvvpLzBR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W2qZ+0B6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpe4Z1101125
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VZQWsayO7f5
	ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=; b=GvvpLzBRhCxecIKFVeCetRJAraQ
	P5WZ6ltbLmngKwdYg1vxJsfyVqbemlxjJrW9xX8A5PfgOdBCooltopkA+vF4OsFf
	cjU/DdzZg9vzbxFZA0PIp8mz3NbbtuEXxLkFP9hP+14013GkrVCQJE37tiP+N3bu
	arpbryCIQkhV26quyOwGFF5GzFHgzcsaEeBLQq8LWGqRdrYnmI/PmCpnqaqXqA+n
	nuLpw4UeGDvaoOPoA9CMrnjt6JjBtE1D3dblxOtBZVSPTZ5kOZAHikIChgvfdQw1
	MPUrQ3JrQVS2oEoKwBp1gVKyKnVjc301RXdKXy9BWZ4CPWbJLHldJKsXuEg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjw8x2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:51:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so4820527a91.2
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 05:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465906; x=1799070706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZQWsayO7f5ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=;
        b=W2qZ+0B6qsUcaSMDipMLbq+fvn0BbxfVHQjFmVWaMvlAwK1Ll6qz9Ia5v3YmEneQmY
         ePXPiu+qwh+VNsKblqmt4Vn0FvtL7VbEVxBV1XTbjpuVjhpS3ZffHw6FrEmFjO00OQ6i
         yNjwmajJ9/4WJWbkxWduowZ00VglgghhbGAxA65S02dLfDaHoBFG6Cies10cvYL6fMmN
         wTXCS49pGfGtjZyx98okjpYrybUoc/Zi7w6bDsnfl+AHLs1szauuqX7o8Z6iDIfacLZ1
         okDOXO9PtTLZPcaxxN1SZXIWKYsUSohZoF3JI6hV2S5NOzSBczBWhAWmGhS/O2v3CkYL
         2+fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465906; x=1799070706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VZQWsayO7f5ePXTEVWZLLZsHh5HzsRlStnrHWB++exw=;
        b=XhE98mNKTCopcSnNyIAvLv8mvuBkEVxeNAe61VtGeZrVGqmsfwTr50rnelSP/SSChg
         JXAGHuKU+xeRuxFoop/lM8HJw7oWqolIoPsC2QHPtcmgXH42iJMwDCNG9LPVn3z824q9
         ufDk98oXnZE9PjNjDHrJMl/l4/ynFYOUGJl6XYo3ZVccuZ4rcFufrgUS+PitL2xyLNVM
         W18OaXUtOT1JAV0JjN6wnan6UNohA7t9Ug+L/a0E84rnNYW2PUTLsf/c72BA7q8FB/mc
         EthLR2C+cX6DEWj0p3bCTOt6cSlBxm2/vnviebWsY1jAioNAtwVlv3OoWtt/vkyLWj9J
         4Yfg==
X-Gm-Message-State: AB4q+uHY1eDsCYhKiju508rBrJwwPMjwj+Z/RKxuC7UYLB6C+RpuYrAn
	O3HFwaxiX1AjfKMD9GMAtybzjkiyNpjNYbExQTnsgPXcsDOfnd8vi2yqw5oMKHk4/DE7YVQ4A/C
	Vj9mufOkb2+NUq/uFzyuBQVo3ociHWe1tAumOOWpxpvEawFTZV2v/0la6AS9beDw=
X-Gm-Gg: AZFdTZcRIS+DwbUimD0FVHdbF/TQ6f/cUQIKesJB5LWqHaTo4oIl4z0rTxuuxDAebQz
	h1ZZe1BNlAaa+Di0Qcn02ni9alAvLaMXdB+mEs6NNqqVncnT21kqBI+0yY2zLyvPrKAfYslEx4e
	GV2Q+9k6ui0cU1uXzowJaSfJ8Fdo1IS8ckNjO6b97r5l5dSgYblmuyYI3N/0Pa6IeeeDzQ/hzkZ
	ToX+9XP7eK8Q6eMTyPYuWqGQcJzwWsshKkocpKOnroPzNNdSpKMxS5AtOwieZxDQhhc4DQkZI0d
	a26RKbY2aHl7Ko/sB8De08hTPrwoUbegsxG1UcsH1hd5ICdnwQ8zH6VrDJgVpc/qytoN5jTsKzL
	5VpDGsTe5lEv8hWjeI8B3zn4wsSM+Ah4jVkxS/eNYE57r2U2qyIcjmVxuek0R/xy+JEViHgn/av
	fWLizDnBTziQmhGR0=
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr16118128a91.1.1798465905608;
        Mon, 28 Dec 2026 05:51:45 -0800 (PST)
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr16118100a91.1.1798465905069;
        Mon, 28 Dec 2026 05:51:45 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:44 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
Subject: [PATCH v7 4/6] usb: dwc3: qcom: Restore VBUS override after system resume
Date: Mon, 28 Dec 2026 19:21:13 +0530
Message-Id: <20261228135115.2721732-5-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX0lZEZR23pol9
 XgtzEcWQUbwy0gyaINeAzFTF5jVT1udFQaJw17uOimhJcsfmNdwnw+lx9q/2nueVqvMqwE0fIhZ
 /8P/NgSHhMk39cd79M1QJjj/nLDRGSs=
X-Proofpoint-ORIG-GUID: KsqUpdrTfc2wy1Gl4cV_Df_YaNDtYI21
X-Proofpoint-GUID: KsqUpdrTfc2wy1Gl4cV_Df_YaNDtYI21
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b326972 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=RQiSzOUphahMK7gFWXwA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfXxkNw3sfTmq/p
 wc+zesLW4gkTRRKuq29CgzwFjx2Wo5SRY3DrtmhdvLiNxBojd4Op0ZAVH1/LAE3/ODtcUUWLItg
 mksS1XagLQ41i3BsYxN2wsX8E61nOog5yr08gTxzDLg3rbA5AEpP//U7ck7m3X2i3uLTI1tg66M
 DFLyk6U//Y4NxLFMYNxaIwoNkf6Bz4lMOQaBCel7BbW3W6OUQy/xnqdhmRr3DnnrBrXqOFGhmfx
 1PANQq7UYhwSnA5IGrBwCB39S1JlGiGBW/N06Ng5YSNnsQJuV3yA4e1GboNt6EsDVAMjAR3bZjH
 WCpRh/UCJ7wnEjvZPgThHl8GIOCUSwCnj6ov155+o8vS1O2urnz5GZ/3Bu1tJ/G25b6aRMQxMTi
 YHIm/lmcRwLkUIjWvFHelPZn8xja+xpvA5/r7v985dRuV/ANHaYfpOjtgUFA6gPAyAdlCV1aqFM
 tiyF/dxD0GjyVZpbQjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

The controller reset on system resume returns the Qscratch registers to
their power-on defaults, which clears the VBUS valid override that was
set up for device mode. Until the gadget is started again, the PHYs no
longer see VBUS as valid while the role is still device.

Restore the override right after the reset so that Qscratch matches the
current role again before the core is reinitialized. Do it only when
the override is wanted for device mode: the role is device, the core is
not built host-only, and either dr_mode is "peripheral" or a
usb-role-switch owns the role. In host mode, or with no role set, it
stays off. Put the condition in a helper, which a later patch also uses
at probe.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index e310d6c9a3a4..a3437d44299d 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -140,6 +140,26 @@ static void dwc3_qcom_vbus_override_enable(struct dwc3_qcom *qcom, bool enable)
 	}
 }
 
+/*
+ * Whether the VBUS valid override is to be forced on while this driver
+ * owns the role. In OTG mode only do so when a role switch owns the role.
+ * Roles set by other sources (e.g. extcon) are not tracked here, as the
+ * initial state is applied by the core without notifying this driver. Never
+ * do so when the core is built host-only.
+ */
+static bool dwc3_qcom_vbus_override_wanted(struct dwc3_qcom *qcom)
+{
+	if (IS_ENABLED(CONFIG_USB_DWC3_HOST))
+		return false;
+
+	if (READ_ONCE(qcom->current_role) != USB_ROLE_DEVICE)
+		return false;
+
+	return qcom->mode == USB_DR_MODE_PERIPHERAL ||
+	       (IS_ENABLED(CONFIG_USB_ROLE_SWITCH) &&
+		device_property_read_bool(qcom->dev, "usb-role-switch"));
+}
+
 static int dwc3_qcom_interconnect_enable(struct dwc3_qcom *qcom)
 {
 	int ret;
@@ -498,6 +518,13 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
 	}
 
+	/*
+	 * The reset above returned Qscratch to its power-on defaults, so
+	 * restore the VBUS valid override set up for device mode.
+	 */
+	if (qcom->state_lost && dwc3_qcom_vbus_override_wanted(qcom))
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->state_lost = false;
 	qcom->is_suspended = false;
 
@@ -717,7 +744,7 @@ static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_rol
 	pm_runtime_put_sync(qcom->dev);
 
 	/* Role changes are serialized by dwc->mutex in drd_work */
-	qcom->current_role = next_role;
+	WRITE_ONCE(qcom->current_role, next_role);
 }
 
 static void dwc3_qcom_run_stop_notifier(struct dwc3 *dwc, bool is_on)
-- 
2.34.1

