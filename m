Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622141;
	b=u/7dN8CacV9LxMzvaXuY+WuG60irCyFvzlZw7/ZR2+edwnk2MxpgZXJ0nVQipDURhckY
	 Y1iUd+biS8+0ZjeRKZj8OK3ab7tTEkuoKrAE360MuN7DG+NVegGaUbVGlNyBI9BrZl7ma
	 NJLUquY8q4rXXdWEMpIiMu8diDTmzuWsAMzPahH0356az5JgFtp7R5WRSMR3cRQSz2Yo/
	 yhnB55aHZaVpf7hp/Vq+Xv1fbo88pe64vrigSOprAth9gGdlZoUadMDcegSd1QZ2HRzSQ
	 gUOolSk01XnyYwg3ZZGwRmyFW0NXnXcvDJVmr8ldmwl5AUJRYo+ozE6nzWQCQH8dVFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qUBBodaxAICie2x2+1N1P/GGisSigoi9pG59/mwc4qo=;
	b=XLWTct6zE4E8FaA3L8fJ/5SKHGPOvZmkXq6opYwRtXb1Vm3N4ZWxJVsCP2+FiLL5+4WQ
	 WCwX/2r1fFXN0sWsBJxdRfFe099kvhrXsnXebmDEkQqLJeYm2AYy9JXJfbaEit8fVzUkQ
	 thVShNSEb2evUQxEkn9vnSYkmnd/Q+irI2Bdb438b78hmH/yhTztYwqxcC5ylfeOkuSk6
	 FXfoz4Bpv+V+z+/gENOOwToJBNLbzno4x06ISX83l+2NDNwT6R/kU1JnKlwHQDlASoCVt
	 DHdbgeBw64OHzm87jnM2e4KEYijZBIV5Jtme8g0vczc89pYAQG79qEVGNNkikBcP8iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z3b3L7qV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8BPydTe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C22606A335
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C22606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z3b3L7qV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8BPydTe
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a7KV1201297
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qUBBodaxAICie2x2+1N1P/GGisSigoi9pG59/mwc4qo=; b=Z3b3L7qVwMyN36kq
	23IKvKGsM0w0+97DebPLqqPeSaKg64oawtQJx/mwqZEEhnvjACM+dBo+GTCBuQF4
	ZXv1tiHdTagj+I1XNgLezjwZDzNxM/Qji/XBrT5ebKRjsjxhSw3bCDeDozh/bjUP
	r45JhWKwPn7UKc1mfyIstgAlWbHCjfVFaIjnZkcLn//0COaLe8Go/Z+wZCbOlMfg
	GFBNiErCcy8fx76PhXg/R/xuD2JaWQiUmWwHF1JOoBJqcIr5KVJWO6qKG7XfCpvL
	ceBlu14vTakECEcDwbKe2rW8TSYHtJKunaDF/ecFcOaW3FtrvAAgDMWeS5092GnV
	ZY1URg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8a6mk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:15:39 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so4307745a12.3
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 01:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622139; x=1799226939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qUBBodaxAICie2x2+1N1P/GGisSigoi9pG59/mwc4qo=;
        b=Q8BPydTe0IHzHCnjmX2VT1vFggIFXHKkyC2mLKzjgLZrfQzQ1pt59GJUMf5Hrt1PLs
         xpxtpPpb30nUzlMLBN8eV4PYGaMKipBE44+GdW77My2oWIYAKmx3NRGNoLwaEdVhSBh7
         VtxVTVHTsWsf+iwGv9HQjCOzB8dmQTwfuSifzPq3BiV9vWiU+UPJPeu7qaEGhAu/VYsn
         08QkVJnpRPYoOnKGjzioFNSHOsDkNK235iDekoZ510gzz9wVhEIGf1xPKwn2Ns6eUEXK
         ED3d8S7cMXYSk11bnUrxITHQmnmHwPXkGyK3ikkUI2AKiLlUfG0CY0faNVh4SzwDTlfO
         wo9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622139; x=1799226939;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qUBBodaxAICie2x2+1N1P/GGisSigoi9pG59/mwc4qo=;
        b=2A3+wb1GIXRjhlm3GIEtBrJRK+Sz7ToxkCcIiUO80f45hW4Bkhxs8aZ0aWoxfGEebg
         mKWL7F5oi9gqDk+c+GehHLjqd3Q0lgEFD8pqu6YQ5xCbndzC5Pr7CXPFhu9pJTOgFya5
         r3g1p+iNQQ4aPtE7eZ7bIIdUAcZoiKcewBnz8Rd6IbM7PR/NgpW7m/fJDGbs9BkMMY6c
         vYY2NEUG3TCIXULeDg9Tx4/yt9uUe0S4qYONFGAPkX8Xv2ZSAvUrIEBoTDRkEg/r49GU
         rUQVXge7Nrxp37zIA/Rh/0igYLI9ajMWSDULokx+4UZPBFS7C9EFa3GXwV2G4jW5kzIx
         cwcA==
X-Gm-Message-State: AB4q+uFYf4Jp0x9ML9MySxe+5w72WFUFB6MlDPUcTj5mrB+gxmDU2EwF
	t3n0ZKLJWbq/vzjDYkfNeiVU4HdqiZxrxyOCXtRTNQl/jstUdEU2KoS5wB0ggQ5RgpWarLfwgmq
	ztloEtulMN7CWulSn0dG1qWLXFHTwOqX7QgMC6MT/5pHTB7sdCDidok2p0prEtWRNkIIOot0=
X-Gm-Gg: AZFdTZcKM/o1YbMfZjIhE7akP3OuQuOHaeCft5Z0VzsKri/KXPmxKsX02EL7noOAVjx
	l2x1yC0ckKBnW99HYVZ0cTEw+0cS4qFmwCKMVqvO6dfq56BOMNRQz97mZbVl8p2Pae9gbVcTQwl
	pf7yLtcZeODWGPT+JS8KliBpDA0TnA8sxT3s9ix9LrZRU+AhVtTet1RQr4E3W+guko6RXc4rr6l
	opr78Wy6Wty0w+LDIPCgCrdyv1iFMj8qiM+/OxDdft8ExvdeZYjLaSDO5Sno/eFDlb1gLBV9oc7
	0I0OG41GtvUZahmak7wt2YO7LeR74Md3/Z21EyemDW1W06nAPGYaf87oV0wxnmuqREBo8A+Yhvz
	nsvpvgdyKvVpKJeCEABi4+rUEjGt5K5RGuPkcmKItJ/X0QpDV4oeli/g+vUxrVIBOmVzj/iCbIY
	vY44SD08D5+c3JN+4=
X-Received: by 2002:a05:6a20:409c:b0:3e3:37ff:3797 with SMTP id adf61e73a8af0-430ddd07a07mr15724822637.45.1798622138823;
        Wed, 30 Dec 2026 01:15:38 -0800 (PST)
X-Received: by 2002:a05:6a20:409c:b0:3e3:37ff:3797 with SMTP id adf61e73a8af0-430ddd07a07mr15724812637.45.1798622138360;
        Wed, 30 Dec 2026 01:15:38 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm23086631a12.12.2026.12.30.01.15.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:38 -0800 (PST)
Message-ID: <a802bf8d-3f52-4b22-9c58-d837c05cdc9e@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:33 +0530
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
Subject: Re: [PATCH v7 4/6] usb: dwc3: qcom: Restore VBUS override after
 system resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-5-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290507@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290507@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXxnbPzq3ZLsf5
 C7ALyrj6MOOHMoL6rrFLz0TbiApywPK0kn/aU/D7zmIp2KwMQLmMoFQcOhLu0FTTa+rLvcH9U6C
 9ETOLp3KQV67dA3CH0ILM5rJtWOjsuViT3sXYJO97XT8K2QjGdea59E+fxjjhibKEarEkFfNeHO
 AZCxlPL4j7wFHAslP8tkzlLgHotxNjfeE4oFXf+UQ4cDgBk/mYE7khI8t+002HD1Z8eDGfpOJHu
 zphexdgTa4vo1ixfgLmw+K3XaAbSwey1aNBMLeeD6Vfcle6Yqpv7pl3nALcfVS7rOHaqKqvJazg
 fTiAKzE+ZR/rJd36vODG6GYTKjDuNTFFVYTibASCXIRu3ZFzLOJadtGgeT99TA9P9nhgDxo9gie
 TN5eB6xIyo71odj1Xk3QMCD04vdwTCMgq+JyPNTgK/MnaBkxDThBj9F+NwyRszd3CQihBnrTGgF
 C0EymWYFEUnnrXyMGRw==
X-Proofpoint-ORIG-GUID: brXgvKwauRntNfFY0NmkWtV4zgMmSbmd
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34cbbb cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=jQkre36gTu_3zxbIXJoA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: brXgvKwauRntNfFY0NmkWtV4zgMmSbmd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX/l6idDzTO0uo
 nwzsLEumAJMJDdyQFGe0QixVkeHkSdEJ30q3xlyXppdgDiuSYtXVJDfaKy25tPDRANbkM8hZ4Re
 Xhc78v7XCB93A+vSyjlNLCpIRMhm/N8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:36 pm, sashiko-bot@kernel.org wrote:

>> +}
> 
> [Severity: Medium]
> Can checking the raw DT qcom->mode here disagree with the core-resolved
> dwc->dr_mode and miss restoring the VBUS override on resume?
> 
> dwc3_get_dr_mode() and dwc3_get_forced_role() can force dwc->dr_mode to
> USB_DR_MODE_PERIPHERAL (for example under CONFIG_USB_DWC3_GADGET, which does
> not select USB_ROLE_SWITCH, or on DWC3 >= 3.30a without extcon or
> usb-role-switch) while qcom->mode stays USB_DR_MODE_OTG or
> USB_DR_MODE_UNKNOWN.  In that case dwc3_qcom_vbus_override_wanted() returns
> false and leaves the VBUS valid override cleared until a gadget restart.
> 
> Conversely, on DWC3_GHWPARAMS0_MODE_HOST hardware with
> CONFIG_USB_DWC3_DUAL_ROLE and a DT setting peripheral or usb-role-switch,
> dwc3_get_forced_role() forces host mode while this helper still returns true
> and asserts the VBUS override.
> 
> Also, extcon (dwc3_drd_notifier()) and hardware OTG (dwc3_otg_update()) do
> notify dwc3_qcom_set_role_notifier() and enable the VBUS override in device
> mode, so gating OTG mode on usb-role-switch drops that override after a
> reset.
> 
> Since dwc3_core_probe() has already resolved qcom->dwc.dr_mode by resume
> time, could this check qcom->dwc.dr_mode instead of raw qcom->mode?
> 
> [ ... ]
> 

The helper has to give the same answer at probe, where dwc->dr_mode is 
not resolved yet, and at resume. SA8255P states dr_mode in DT, so the 
cases where the core overrides it (gadget-only builds, host-only 
hardware) do not apply there. Extcon and OTG-IRQ role changes do reach 
the notifier; only the initial state applied at init is not covered, and 
the comment says so.

>> @@ -498,6 +518,13 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
>>   				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
>>   	}
>>   
>> +	/*
>> +	 * The reset above returned Qscratch to its power-on defaults, so
>> +	 * restore the VBUS valid override set up for device mode.
>> +	 */
>> +	if (qcom->state_lost && dwc3_qcom_vbus_override_wanted(qcom))
>> +		dwc3_qcom_vbus_override_enable(qcom, true);
>> +
>>   	qcom->state_lost = false;
>>   	qcom->is_suspended = false;
> 
> [Severity: High]
> Does dwc3_qcom_resume() also need to restore QSCRATCH_GENERAL_CFG via
> dwc3_qcom_select_utmi_clk() when qcom->state_lost is set?
> 
> dwc3_qcom_probe() calls dwc3_qcom_select_utmi_clk() when
> qcom,select-utmi-as-pipe-clk is present, which is required on HS-only
> controllers without a usb3-phy (such as SA8255P).  The reset above clears
> PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW back to defaults, and
> dwc3_qcom_pm_resume() then runs dwc3_pm_resume() ->
> dwc3_core_init_for_resume() -> dwc3_core_init() -> dwc3_core_soft_reset(),
> which can fail or time out without a SuperSpeed PIPE clock.
> 
> Caching the property in struct dwc3_qcom and re-running
> dwc3_qcom_select_utmi_clk() on state_lost before clearing it would restore
> QSCRATCH_GENERAL_CFG prior to core reinitialization.
> 

Same as the reply to patch 3. QSCRATCH_GENERAL_CFG is restored by 
Filippo Falezza's "usb: dwc3: qcom: Restore UTMI PIPE clock on resume" 
[1], which this series depends on (see the cover letter).

[1] 
https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/

Faisal
