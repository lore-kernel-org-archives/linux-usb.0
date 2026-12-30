Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622149;
	b=AcBia4ue3Qcdnh25FlcckllJp4LVACMu5kpjJXuUAHsaD2Sm9YoQ4kT8TE4x+aAPJpDv
	 YPc5hcTmVltOP194Zk3zN/2gq5gOuOsLcJvPwVhhYjy5HH4ULey2ZAU75G05eNziTmm6c
	 0kiAj+oU7ss3oWBYUt2qHE+0X774a+/5wV31URtoDrh3xHVp1Ju6X4g5abkDONup5tKpw
	 lLAGFdNksM/CcTLkl+kVVHF+my/C3JnGPJGRDWozahf0W6p1fxZvwBZjfta1wgusoQ/Li
	 8JIzZD0jAaSiXo7KVg3WbZJg+EB8TMwqq7+pGL7e+hFpG0XWWZiUIwMK11N7u7kqDWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=;
	b=ZinLRrI5R7P/E35M4v4sA6Q50vJ1WK0VZrimAYiIC/5udxdeVKjsYQ+G+CQJaFsc1I0V
	 TpI/nMAqovI+5YXF2uiDr2JQU572wN2AOQGAAeO+UKGupLPWTBPSNZzFe+sgOnDc/w84Z
	 f3i4+q+YGlQpaJE6TAt5Qke+6V5qNsgo0JNs8VCDaian6ZC1pt85zR31OrsfRNtsm/m7z
	 RjS95U/FBYWtqMyE5f5f3g6BlVdRDRal7LH9mWtkzgw9+YsG+n1NpFvmSOMzx7T8gONKk
	 OjJtyYJnb759bdcn2fxt9ZiEE5TUC9zIGOnNR2Ds5jGVd6Hew97F9rJIKnODlf6GRqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hexnp/1K";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hTFAI1MC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEBB606A684
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEBB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hexnp/1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hTFAI1MC
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a2nh339719
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:15:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=; b=hexnp/1KFa87nJGm
	68bxCLsevQA0gl4BhqAipYu/tgBp7LGa5mnvFPY3dRaVZiHVqdgMvxMBkggxlGNN
	P7HYtq4WCtThwD024Oe9qFeKl2oM2ygxz3+8Euc6nk7XW6etxvnfE8pumfUpsiPv
	Se4w3aOpa/tVJATKHgVQjg50lOx8C24LVye393kSmSFJLp23lcBL5YxKROx7SbZJ
	UA016FNuS8syFByrrPGdmUA9QWZoZ3421uVEEN6S+EQqK+x2r90Zk2uHj1W4d1sD
	9TD5IApHdtjiFqCbjjXdfRE+GR8FiP40QsKh2MpgFxv3F7gsLiX/EgcRMAYkBeuV
	osX0ZA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnpa6mb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:15:47 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce4b5d97351so287719a12.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 01:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622147; x=1799226947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=;
        b=hTFAI1MCFhzd4w3qmeCjlzEAGitkfnhVAA+69fFRYrFnJoXlDfHOlLTZPOtV6jYv0l
         Z3/hOpr5fKCrFCCyVBO03NU5MLgY7tuxjmppdaBVLqYNjIZz1wUgIRRltYOJuLPyDx/X
         9YcqYOGRfNqHTl7XJgdNjzhEjpdfiZit87RiW3vN/DpxmEXGemnTqLpB+P5VdIPT0eB5
         wuZm/ZBjnhTlc3QuxSL44Tf8RhXUxSQV6V7uf0W0a/iC01umtqeFXtKLTggULwmh6sFR
         QIYlm/lAm9p9XdF2/drtS689eG6qFDwEUEPHxKsb6hEpouarca1lkP66p6SH8hKixpMx
         VO3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622147; x=1799226947;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=;
        b=kWsth8alGNs+BVHGKOo5PSPsOUzXZ6LTN57Hof3GWjQmksUo46eNGfLerKSjuJjgK3
         Y0E7DSbO9B4BjVtyCdpFBeM8gaYODgj9KtPiap/KS5aV3jbmaps7gzwhxHPTGs81f5MK
         cfZHYRMS7lTkAiuQlu7Yza6zw9KlXfdsssIo6nF8LRUNU8wXT9ohNnhKokZiF+kUZ2PK
         trvqKfOWVWhCacMHAUqIEgTvicj0AK0UqJDyZ8BVm6/4muRsONpWLByhBBbz964Rd/bl
         ZkQCzFXgRzBLOkl8Bjlx0KchtTIugt682hSiUekW/MUKpj3Fuyd7kjVxOMGhF+TgN4SV
         6jVg==
X-Gm-Message-State: AB4q+uHfHeSnKi6ReLiTGXme7cBxjrL/Ll5/6b5rgZpznE79fSTRgPZ2
	I0Dn4Uuk7iQF9PCQTxHs9eUSPssu+Iw3MgxEpPwe/avMFB2u+ZEGq5y3suDw/Lu3CZCvQtatX7n
	yeFHmlkiMkhqOQT5SLBhKjOxCaqLNgAhC0bcoTv5OyLN6gD0R8uPZ3NA0+MtuEnQ=
X-Gm-Gg: AZFdTZcvAkjziOJs7Q6uyjBgbRWjJuouqKhEiEU5WVwiXzHP1rQcjgifeNsNPafiKu1
	Opgt+QtwqxFrKErdLnyhRKTvPP9L96PiQea7+TNFSrXxKuEYLf8mDgpxfQxfdmyfhdTsDLjVOFt
	sC/WBt9JnXO1od7re6IKriFgbyZiLzV3Zvt28UwbH+EIHMNTlzZ5rxalbF+VfmFiLjc1fYwz6gi
	yLeFHGfEmxiMS+hSSwE2oBPfb/qZq76A11LSsJpypPGkCXh8j4MQ0cwEALBG7Po/ta1BSAGfXQG
	9OrMDBvjIEEGlr4uFPV56WlUsXBoxIUTqmdt4cHjni2sEpEcrY7ZOOTDtX7FYVCdN1mLDjI/XnW
	EBka8NVyeENYB/DbxgVo7yvvcHsQK82UL9U0CHurxiDya24C3ywA29xGsg/QPVSglvxeDw/Ktsa
	eenhKO51pOVfDU5tc=
X-Received: by 2002:a05:6a21:7016:b0:42e:a076:7ae4 with SMTP id adf61e73a8af0-4306c87664emr19036610637.37.1798622146825;
        Wed, 30 Dec 2026 01:15:46 -0800 (PST)
X-Received: by 2002:a05:6a21:7016:b0:42e:a076:7ae4 with SMTP id adf61e73a8af0-4306c87664emr19036597637.37.1798622146335;
        Wed, 30 Dec 2026 01:15:46 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm23086631a12.12.2026.12.30.01.15.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:46 -0800 (PST)
Message-ID: <a467d24e-bd92-41d5-b7bc-b87986602a56@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:43 +0530
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 6/6] usb: dwc3: qcom: Enable VBUS override at probe for
 default peripheral role
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-7-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290510@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290510@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX9AtjQPs5rItG
 RisfnHDmp430AUZO5BgdLUf5Sdu7qHlkP1DrBXWcZTygBqPusjuGGEVObuZz5vwe207PQobPuS5
 PHrcBKkrskVz5/3yD0c8jk0XnU3AnKc=
X-Proofpoint-ORIG-GUID: ccQHMi6Hh6KmjRFkxm-XTMuIHNZSjYiP
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34cbc3 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4X8d-wMobFMCbzPk4VgA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX3hz2eKnHVaO+
 X2RfMHuVPY4wBt7GmFjbPkzQNWF8kbbn/0OQLCUJ1M7EjmrGrkgkLgS78JM9m6XpP70lItSAKbN
 q/EyAXAuITL2gh/OiAnt5NZz1u6sLIbzia8GBzDB8LsmakcE0Dtef5aU/2NNfIzmLuE6M9KPZ0Y
 FPHsK51YoeLngUDohE3vY0kzVvecgafzdUmxCdyeuuwEJvRfS+SudhsOLFfngyqRiAmvNBr7xoO
 l6TEKd2b0vmDl9JdThd5YpqJYe1NqPaqkDZVwGp/YiBEQgfDIqTa937v0sg1yA392f8DiI3wPD/
 q7hPKK6fb8sO2GORUwXK/9ozZDdgCnOW6eeA+YG3o5yjsaHtdcEwCgZ6phRLTQw/VHldLrPg9J9
 ysgMwlRYNIAOWCQeIH6zSbOhYqevjE8Bp+Lm2R1Xp97eFytGJlWPwmTCbZrHDxbBPgZUHC+Z6R7
 MUhrcjjBQ7z2LkS7c6g==
X-Proofpoint-GUID: ccQHMi6Hh6KmjRFkxm-XTMuIHNZSjYiP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300034

On 28-12-2026 07:38 pm, sashiko-bot@kernel.org wrote:

>> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> 
> [Severity: Low]
> This fixes a regression introduced when dwc3_qcom_probe() stopped enabling
> the VBUS override for non-host modes other than USB_DR_MODE_PERIPHERAL.
> Should this include:
> 
>    Fixes: 21188e8d6d75 ("usb: dwc3: qcom: Implement glue callbacks to facilitate runtime suspend")
> 

The override was only needed once the platform started suspending with 
power loss, which this series enables, so I did not tag it. Happy to add 
the tag if the maintainers prefer.

>> +		dwc3_qcom_vbus_override_enable(qcom, true);
> 
> [Severity: Medium]
> Can dwc3_qcom_vbus_override_wanted() skip the VBUS override when the core
> forces peripheral mode?
> 
> dwc3_qcom_vbus_override_wanted() handles CONFIG_USB_DWC3_HOST, but not
> CONFIG_USB_DWC3_GADGET, and checks raw DT qcom->mode and qcom->current_role
> before dwc3_core_probe() resolves dwc->dr_mode:
> 
> drivers/usb/dwc3/dwc3-qcom.c:dwc3_qcom_vbus_override_wanted() {
> 	if (IS_ENABLED(CONFIG_USB_DWC3_HOST))
> 		return false;
> 
> 	if (READ_ONCE(qcom->current_role) != USB_ROLE_DEVICE)
> 		return false;
> 
> 	return qcom->mode == USB_DR_MODE_PERIPHERAL ||
> 	       (IS_ENABLED(CONFIG_USB_ROLE_SWITCH) &&
> 		device_property_read_bool(qcom->dev, "usb-role-switch"));
> }
> 
> Under CONFIG_USB_DWC3_GADGET, dwc3_get_forced_role() forces dwc->dr_mode to
> USB_DR_MODE_PERIPHERAL and Kconfig does not select USB_ROLE_SWITCH.  On DTs
> with omitted or otg dr_mode, dwc3_qcom_vbus_override_wanted() returns false,
> skipping the VBUS override at probe and on power-losing system resume.
> 
> The same mismatch occurs on DWC3 >= 3.30a, DWC_usb31, and DWC_usb32 without
> extcon or usb-role-switch, where dwc3_get_dr_mode() also forces omitted or
> otg dr_mode to USB_DR_MODE_PERIPHERAL.
> 

Same as the reply to patch 4: probe cannot use dwc->dr_mode, and SA8255P 
sets dr_mode in DT.

Faisal
