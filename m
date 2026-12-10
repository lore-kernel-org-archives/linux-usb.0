Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912055;
	b=nBgR+sLriF2nJppUxEhtq4ZXtX2FSeYG7fPDAE1Gejw1kcgnVb24WCO2HF0ksgUTq7HE
	 /qH4r5alyIUkv5BKaFXi7ILFmoR3Y9JO4RTPnN952qdBEsoaeepK8OkRTdPVTztzOR537
	 ZJxomtY2YxiZ9h1uN3cwgnQlt4HlQTi3vYwP9gplMgcWOY9ohtT3XLA3ZF/j30YKCOc5N
	 hNVmVhLilJSa//0A4LCKg4eg9u7Ufz+Uf6eMgd3F7Z4O4N6kFoABjeOlK0IWnO8XDYX7O
	 FujUjItbhKVEukl7z44SgdYudNhcsLJNK5TZRJQfAh6jVf1Oj+UxFvBlVbjfSy7rYYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HNiKjgcfEshdpkHRQD+9ayWPrxDwQaP/VoJPBhm1bqc=;
	b=DnzWzg+WXPiTQhZLC64ZP+mKx/iPgKTl8d9qfd+ugWe/P9QuJfFzgqEmXrlqY7/HxDQ/
	 pWCBBG9A9btk/pBTpb+Dzw5JVwCyhm82YCyaspo4jJ3WV/T8QFY+v0KhY8ljoIQCfsQEm
	 teGptFyQcvoivfJDg/kk0ifsBlyzEFVpaicVHzx87WlMYu9pp6w1hxOKRHyIO8mLlgyaJ
	 k4OW/W5HGfdDAbxCdwHonaBhmko9YFyH741kL69Seq1m0mDtKKssruyqx4uGJiSVeEhZH
	 sADfxc0xtfgO8CK32Ej15OHhRje6WkBEP6NVJdrMtzgS7X1u4ToHcN/m17znNlJb02w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ilQQX3Z5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Na5LdByt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B424606A325
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B424606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ilQQX3Z5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Na5LdByt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACc6BD3900661
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:14:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HNiKjgcfEshdpkHRQD+9ayWPrxDwQaP/VoJPBhm1bqc=; b=ilQQX3Z5JhTbr5/p
	1jvsjpL1nhOp0U26+Edo+SDKo/xnmk4NjmG+3E7MUT/72t9POomUe8bqQhVWrJjO
	KYT5AJNYYVn0U7GX1bdFe8Pgcu5fecP9tVZaK3ruy7BAtwEGsQyMSAqK3c8zNPUK
	ZTBge9AJx2kpVnYib+JP8iyn7BhlcZqxe1Evmee3ARYUUBoUkzf6Wa6DgHXFXVHI
	PEpTEsXQXgs6PWXF2UW3tXapEZZG9uQmG5m8H7CVQxrS165DM9AXE6ZKKQdzzFYz
	VUFmWVnShgyEohhcufre1Kl31cGGezLmaI+VoKsYSurIzZf82WjLNjCerwWjmvmn
	HJctMQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjhg0u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:14:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so3473681cf.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 06:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796912053; x=1797516853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNiKjgcfEshdpkHRQD+9ayWPrxDwQaP/VoJPBhm1bqc=;
        b=Na5LdBytIdIlbEi+LHMLJHAlNqnyCzPugzPnceTyfasedljdiRCi6f67P02lPS9Drt
         HbI7JxejpLxsohTdG3DxhxLitYEDyeZ5I80kFdgEG/RCCmJsEXH08OMF13F95a58P92L
         I4YVhPzS3MNvpgJhTIDacAySZNXy04T5YGJo0h9R3p5LTwkMY4c5569b047HxEiDdAVA
         U50cZQUFTm19JsWGUagwMcp928+8aIFuYtHSjyWds7OO+tRC3DCMIbVfT03Br9dM0F3T
         s0PtBMhZcr+BLmQocOBhPJPeKIXDkjB5/+DT/9F/rYCHoeIEPGCbx61bh1d8ndcTzKH2
         qCCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912053; x=1797516853;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNiKjgcfEshdpkHRQD+9ayWPrxDwQaP/VoJPBhm1bqc=;
        b=wEEjoS/D13M7RB10o4Km1IOKTusWqHjeRJNQPcptTLnymx3R5AY7gLcF68FydrOKYZ
         zD9frPOJvMRWYYEp+2Q1sh0Y3KI8QYz8OwaoTktBaQ99nk5is1ffuAIQuTTlD6k4SQJU
         ZHehigM0JHIXb0wd0gbyn41k0eGeIS1xBXLJgJIlZSl6DdV83lDJqRzm27UC1D2SqBcu
         QL72MJo5H2FCPqZ87BUFIKjmZkBhT23GyJvTwYUBZZNgWRjr23PuC1ZHhsenIbO5cYS/
         P9VT03ksC6ARtedpvsbSwhSy6clqPbshG24xzJEv/FyZSXZs2qmj0AeIvYzgKFmLZJm/
         /m6w==
X-Forwarded-Encrypted: i=1; AL+hErF41BIFM+I/bEpOy6GZ5y/i5witUzZ4qooOhph8t/hts0kw6hPSI1aey2bkBYhXYAYW75GNWhY+V+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJf2v+x1l97/Jcm53K+5x4S0RJkJ0+WRn83llKCCGSgxvYR9FJ
	AItDM58sQnG0TVXWjGt2nkGP1rnNnx5k3nX1itGHCURxmYtU+A7qDxhQwX0on0+bz2OBqRGmBNp
	PYkMvDzCnhe54VqUCc7Pqtv3/d29QSKFcNBp9IxhIWbmV4BJanGExpPp5wDir4W8=
X-Gm-Gg: AZFdTZfIM7NPDt/ocO+dkYfSlTZAHifqSrvLKb8l5pAZLOHg6xWejLbALnmyfXaVHj+
	vYw5GFrxkrYr0daMMbf31RFEQw7dDQg9clmKR64yQ61g61Y+uKxJVIC2/djtmX1Z2OmyfYFTsi0
	ChrOsmIV8kAFkm9tPNfauT4keNXilKz9bYy2TTAGP2K62tvXe5M0xbc3UrnWa5MFWto/Tn3Mcq/
	lZcnbrEV7FrYolWMhkm3LtIs8CqAXQFeyAdIIhdG3rF6LmdS7HZAA7uAj9MJahK8Qo4cfGJPG7V
	9O0rC1q4T0jysuACZaGrrwz2lTVgyZCg3uWTH8d6ERVRd0Uw7DDrsQ9TwFlJ/WRTP/OPKjAMKni
	xgi4ZdrDTnGdSgi6qYN0d5iB/sRIAz1bLUtN7vWUksCFBP/aVI20sbGtHBRaw3hiESuYxyaU=
X-Received: by 2002:a05:6214:240e:b0:923:c9c6:48d4 with SMTP id 6a1803df08f44-923ca1d26b4mr99461846d6.1.1796912053024;
        Thu, 10 Dec 2026 06:14:13 -0800 (PST)
X-Received: by 2002:a05:6214:240e:b0:923:c9c6:48d4 with SMTP id 6a1803df08f44-923ca1d26b4mr99461116d6.1.1796912052337;
        Thu, 10 Dec 2026 06:14:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045743736sm11445561fa.2.2026.12.10.06.14.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:14:11 -0800 (PST)
Message-ID: <752f2de6-ceeb-443f-821d-bfaa0f31c641@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:14:09 +0100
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
Subject: Re: [PATCH] Revert "usb: dwc3: Resend full Data Packet for
 non-compliant USB3.1 devices"
To: Marek Szyprowski <m.szyprowski@samsung.com>, linux-usb@vger.kernel.org
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <CGME20261208094540eucas1p13631b530277964bfb9c47c8b38ed8ba5@eucas1p1.samsung.com>
 <20261208094516.1347828-1-m.szyprowski@samsung.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208094516.1347828-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: A2_sRlfYAFErDXyZT_3gTmy6Ujh12SOH
X-Proofpoint-ORIG-GUID: A2_sRlfYAFErDXyZT_3gTmy6Ujh12SOH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NiBTYWx0ZWRfX5KLilBLqtU/E
 sAuOlmUfCndYY88JV6/8xewAwoKPrXTLvQIVVXFt6uI+pdv/8CBxgU2RX24fZC12OWng+LBIPkp
 gAUnt2LySYM1yWsGciCXLNw6WQgQisk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NiBTYWx0ZWRfXy0IOUs4XmBRt
 6uZop31oA/35VxFVtKxiyY5JgdhQFpUo2n9uvODcjbzN2WcQhGfW60IbQ+3uqdUO0fERPsSTVHX
 03bld3lijUXep0XI0/GHSDPHBMc1SbsCzUC9Ls8e7Z8x/U/TKOohVjhy61yACPa76c4rn2yi4CX
 nHneHauNcP8UC6TfinsZTkurhs9BEyhJzRecCSyQyqFnoWvZCjaWUPPj0cB9PuiSqhO1wKMOApv
 B1N7+4DOlj3DIRGaudbPhgfwI3aQo4MFn3t73z7Mq3vATgZFxWabZeTHMNx0w5z0JIgmBlo9uuv
 mnYvaNpC9g/xAwkjpKMZyziUoQlpKIiR/iBhVN0Viw9E3AAMwN5d10wfReZ/bh7wsBPyZyMbAQ9
 urv4OQLtSVfo/8nVf02H9G4a0zXwmiYOV4YNY6UiQolvqLg9P+e8blqnPRft5uj+KGeBk5m72a5
 QVp+TiHTL1JuiiZ/brw==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ab3b5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=hD80L64hAAAA:8 a=y_eXNKFQMB034M2s1PYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100056

On 12/8/26 10:45 AM, Marek Szyprowski wrote:
> On SM8250 the DWC3 node has reg = <0 0x0a600000 0 0xcd00>, while the
> DWC3_LLINKDBGCTRL(0) is 0xd058, past the end of that mapping, what
> causes the following access fault on Qualcomm RB5 board:
> 
>   Unable to handle kernel paging request at virtual address ffff8000809de058
>     FSC = 0x07: level 3 translation fault
>   Internal error: Oops: 0000000096000007 [#1]  SMP
>   Workqueue: events_unbound deferred_probe_work_func
>   pc : dwc3_readl+0x30/0x198
>   lr : dwc3_core_init+0xb90/0x1148
>   x1 : 000000000000d058   (offset passed to dwc3_readl)
>   Call trace:
>    dwc3_readl+0x30/0x198 (P)
>    dwc3_core_init+0xb90/0x1148
>    dwc3_core_probe+0xd10/0x1764
>    dwc3_probe+0x78/0xc8
>    platform_probe+0x5c/0x9c
>    ...
> 
> This reverts commit 1a6a25d7e0121d611c536276034c81073245c258.
> 
> Fixes: 1a6a25d7e012 ("usb: dwc3: Resend full Data Packet for non-compliant USB3.1 devices")
> Closes: https://lore.kernel.org/all/97c447d3-0577-467f-bc38-7417d0909623@samsung.com/
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
> ---

Ouch, sorry.

I asked an LLM to scout which DTs this is a problem on, and the
answer is basically "most Qualcomm" (which I'll update and
"all socionext/uniphier-*".. I don't want to break the latter,
and I see that there's the following hunk nearby:

if (hw_mode != DWC3_GHWPARAMS0_MODE_GADGET &&
    (DWC3_IP_IS(DWC31)) &&
    dwc->maximum_speed == USB_SPEED_SUPER) {
        int i;

        for (i = 0; i < dwc->num_usb3_ports; i++) {
                reg = dwc3_readl(dwc, DWC3_LLUCTL(i));
                reg |= DWC3_LLUCTL_FORCE_GEN1;
                dwc3_writel(dwc, DWC3_LLUCTL(i), reg);
        }
}

which touches a register in the same range. I'm guessing
socionext may have a version that's < DWC31() so just fixing
the qcom DTs should be OK?

Konrad
