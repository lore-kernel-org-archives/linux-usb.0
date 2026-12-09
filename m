Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811250;
	b=UIZik2X04jfBUdbhXOnIu+Lq7/wwZA/6q21h2CNcgGdgQkcQjGc/Q1o4xGyoFZHLxjLm
	 yj7aflVeuBsvl932kLzT21fnenXHnIncf1394qI0CT4cgrTWdTzFDcmOyV/iAdGD1CPPo
	 LAefFvq6jwu0yN+zLfH5LPT5gO/NXCsyRptIKqLA+OXSx1+VWNrsp3KU5AYFO27vIPQH5
	 K5g1Fp7HKRp48kyVUAAVKAr1ys0qXuWYJ4/kZDdDxeT948azCPu/JGT1qjO8QkL1Dtsp0
	 vyjE8QFcTFFMnVKxEbArxGSHBNOq2GiJo68rYb47d6tyOBpkFWsJ8ZZUKSp2zB5F+GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811250;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jNJ3j8x/vZylNdfM4cZSTtzhysvEG5LY8Em2749bhis=;
	b=xKzHMpeSn0+Uc2rIkYvFF/OsYyhrA43E2HRtNHmnlODjret8aKxXe/7g7WSVzh9zbuH7
	 ptlu6yo8vqgY1yiLbcTwcyv2o33SISXK/c2wCp4uX97jyEMuTU3DIwhtv8zYQSTHp4FpV
	 2Twi7rrfkelq/HcgacFUwgCQUmQeFQ5nN8AMu4PyXK1I9pD4bVe1xh1EN2MJc38mDpYIJ
	 6eO96w8A0UfBmlVm1+3gosLEYbBAo2P5A/P/Wtkiwm1pIIsUo4G4mz1DXgEOF3Ecyqj6h
	 lNjY5sfBybQQVN1+jMx8hD+z7SKGSUi8fZTh68tJnIkvUgiu5SYPwIsI99uz1gibQyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Op3MBllA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLoKI1TT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F30606A689
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 10:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62F30606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Op3MBllA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLoKI1TT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aYxq709062
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 10:14:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jNJ3j8x/vZylNdfM4cZSTtzhysvEG5LY8Em2749bhis=; b=Op3MBllAV99I2SRG
	P8r/S1R7F62WXlsRkBRhpm8KIWoAhxUXVlN4VBZkstLRDH1mX24UlVV5rtpLnCMV
	9uEZYyyxGu4Xz8MYjwYD1Mu/NczewwRr4FT0HzO8VYCVJSWV5GA8SrxfyWno36Cx
	q0pmb7XtiovJZwEIZDLrVYVe22E69Kkjyx6gGhye/sM4crFCUzEdYkgp8t23tsGU
	zV0i1gmUdwUyDzxEPmCaSelvzowsJA1dGoZ283Vjk736XZVDYQtSHrT56iClGuaG
	ZEOjyR1ecWTd02FnJuaXHjtaNN0XLJc32TdAxiT8oqufeF9Kw0aFZ7cRZ8kW23X9
	cHHbTw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92tnm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 10:14:09 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1551551cf.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 02:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796811248; x=1797416048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNJ3j8x/vZylNdfM4cZSTtzhysvEG5LY8Em2749bhis=;
        b=VLoKI1TTK2T9LKc+vMvCi0NoLMTF8FANUZtWZAzK9Ck8q2KPrAky3PsbZZgrx5JUQ/
         Tn2ZHJJtqcxD8cVdnk3nA3HJFrPbhVzP4YwudCUhW1Qsjkt38bOCXtJPyRSS3505zXn5
         cwZYuxjC560lNukV3zPxEJZkOVH6pW64INFVNFVQQW5ABkXuWVqoVhuiVnXtJQSGNcaW
         guDMzrpEE6mrX/dXJAwxz3ykxJcUZiKb03AXt8NPgamfwRiK2DVxIXis57W2XVqT1YbF
         ABe58Rt6h5qGfuX8z46SNcIX/nt8z3Z2HOC8b0/Ou9PtpfEl0QThbUZNi/U5XrkzajVy
         K7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811248; x=1797416048;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNJ3j8x/vZylNdfM4cZSTtzhysvEG5LY8Em2749bhis=;
        b=MyOfEG2MVHDYxIE+Y6RberXG++xT6nPP6ctlS2QPuZpyI6SzGlGW6Cww+KV+56cgjG
         zxsRbKv3DCdj+vGy0LBhmUasdh4wK41UMDvE2vpXPnG+1apa2uAcuaSt0+BumPvEvJuy
         m2C3WmQCLaZBxv6IODEZ/rOC/kbfZOhdXd8PO9/P8crMfeZld2/Hz+y3veZTbZyz7KKF
         RKDFONxKeak/hSfTjUR9zEQvpipebLYnW4M/IsyjgazNsBV2nyzHepBh/8ujGpbLfcCx
         B80xybhKa+RAQJwe8oe9mEc3sGgrD7YpFrzPBsHQWn+vkC5m1e/7yNPxuTlhkPaEEnBg
         XyGg==
X-Forwarded-Encrypted: i=1; AL+hErHckHadEaueQ3i9cV9GBgYG4myU+E/K+5ZLLvDQa81i5QGDX6nHU+HFx7S2dhYFWtkohmP4F0RVC6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VfyIy7GTQIKaB29uVybC1/Z17Iq7bxeorKfYdGA0WE5Xubtn6
	P0AmYF/Tuo+3vPojtNFiGSXdPYljPSqm2g8PAAKjsX+9HDdOFwL85Y+xetgsemg8aqOM/zG69JR
	eJlBbFXcnIz+WS1OaCNROFpIHG7VWr+Y25OO8Rbjw0LIxGbfa7KBILjvZG9D0NYI=
X-Gm-Gg: AZFdTZebIbKf1iSjOAUICdeuO4Wu8Hn8L4eLc/g0IiFQmv9jjG4AwUfobnA+NfND21x
	qVW/IQk0wVAjAB7U+O5czclQP7oxHSXisIs/Nqoy6dhiZA4/oHFhTuO6nFliO/yMWcKtd1GdQO+
	oxSZVta7NZ44GoJ0xSCmTkAKTuv9gl9wZmKDTwC6DncIRgqwxJ1kPURW/4qF1rjo8BOP1dZ4RiF
	jz3yY6W+o6/hcYGoo5nLgPVvuUo0tcsd8ms43RDLXU3xyvDNBPUHyQkfcDQ2Y74bGN/z7LCDJ8L
	DpWOVnIS2Qr3SGjDQdJP1bDB3Q5sYCm+CHfw9zFKT4yy+Yv7wT+X2jt1p4Fsun4sYjH/bcEIE6T
	7mMFW5tffTuxEGvN8MBKhwZMkRNcytCpWGPq02Z1CsBSqnSmulwFhyG1t2ZYdX1kv4t26mw==
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr8592681cf.0.1796811248277;
        Wed, 09 Dec 2026 02:14:08 -0800 (PST)
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr8592481cf.0.1796811247875;
        Wed, 09 Dec 2026 02:14:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8153sm65418266b.35.2026.12.09.02.14.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:14:07 -0800 (PST)
Message-ID: <227f4e89-ff10-4575-a629-351aecd62b38@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:14:05 +0100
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
Subject: Re: [PATCH v3 2/2] usb: misc: qcom_eud: set the TCSR check register
 before enabling on QCM2290
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
        Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-usb@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261124-qcm2290-eud-v3-0-4f31aef8c1c3@oss.qualcomm.com>
 <20261124-qcm2290-eud-v3-2-4f31aef8c1c3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-qcm2290-eud-v3-2-4f31aef8c1c3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b1929f1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=hA1Jhnw9w4DzUfLgYGgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX4w882RpxL2w9
 N4TSb3scdR+/8K/IBzzXAptJRo27356kZhdYT5PU5oOyZURmEf8ZsN51CIxfw0k5pf/omWRyBi4
 kbsV3cZ+QzpcnQLIOmsCdO3en0Kbr4P4chK8cGZxybQb7yPSIOYNbrC1noWTSsDH0D8Pjy+u9Ez
 6qbJbqaAtbXgBV93TQBP1jQTwXzdhwpb7ccxmjVxmxLJcmLeRE8bT7RDncwHEymucfAJKq56l8E
 9ExvKZpz7mlxmoDQC4WNcOF6vPSJ2fyXwX0R0OuTRotO6nyZJ2+JiJTchN/8a70QoZaiVuj4fQW
 a3XoWgzsNz+cwBiZxIKMn4idQ4ZgwKommapyP+bshtDWwwBc7y3ek90VebY/GZAyyOK8DQJ6FJu
 A3VqbFUIG2N+HoX70wVswVjY70KfxigbodOE6lAo1KevzsHvQRF6F0WS3Qzomkt0ycZ0aPGWAKR
 YDaodipI4cotzHo5HKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX0NabeMR0fYQN
 EBcicgwLHO9R15lhL3T5pX5BZy499pR58MHCu8DWswhVnRHK6DBC9mVnQSekRJwap5NtKlOPjsQ
 TlVrSnEnBjPLINdCMmqlaSNTOgmb+Xw=
X-Proofpoint-ORIG-GUID: rYSCfYa-7QcjNbo1FKwrxSYPgwX5meB-
X-Proofpoint-GUID: rYSCfYa-7QcjNbo1FKwrxSYPgwX5meB-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090037

On 11/24/26 6:46 PM, Igor Opaniuk wrote:
> On QCM2290 the EUD mode manager ignores EUD_EN2 unless the TCSR
> register TCSR_APSS_SPARE_REG1 is set first. Without it EUD_EN2 is
> accepted, the driver reports success, and the EUD stays in bypass.
> 
> The boot firmware sets that register itself (TCSR_APSS_SPARE_REG1 = 1,
> then EUD_EN2 = 1), but only when the device's debug policy asks for the
> EUD.
> 
> Take the register from the optional "qcom,tcsr-reg" property and write
> it through qcom_scm_io_writel(), like EUD_EN2:
> 
> - on enable, set it right before EUD_EN2, and clear it again if EUD_EN2
>   is refused;
> - on disable, clear it after EUD_EN2.

I'm not sure if we need to clear it at all, but might as well

[...]

> +	/*
> +	 * On QCM2290 the boot firmware sets the TCSR check register before
> +	 * EUD_EN2; without it the mode manager ignores the enable.
> +	 */

I think this comment is unnecessary for the driver and the mention
of the boot firmware is only confusing - it sets it that way because
it's needed and so do we here



> +	if (priv->tcsr_check) {
> +		ret = qcom_scm_io_writel(priv->tcsr_check, 1);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	ret = qcom_scm_io_writel(priv->mode_mgr + EUD_REG_EUD_EN2, 1);
> -	if (ret)
> +	if (ret) {
> +		/* The enable was refused: do not leave the check register set */

This is also a bit claude-y

> +		if (priv->tcsr_check)
> +			qcom_scm_io_writel(priv->tcsr_check, 0);
>  		return ret;
> +	}
>  
>  	writel(EUD_ENABLE, priv->base + EUD_REG_CSR_EUD_EN);
>  	writel(EUD_INT_VBUS | EUD_INT_SAFE_MODE,
> @@ -65,6 +81,9 @@ static int disable_eud(struct eud_chip *priv)
>  	if (ret)
>  		return ret;
>  
> +	if (priv->tcsr_check)
> +		qcom_scm_io_writel(priv->tcsr_check, 0);

Let's check the return value here

Konrad
