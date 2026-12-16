Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415348;
	b=dUpFtZqw3Dsw47DqPTPmIvjH0sfZdttDIXnsnsUTf0N2He9+4fb+jztTgGcVCFtg3yi8
	 b/GY3/XfLzVquHZ89NomOQytMYu3bMDxgwEZnBrAr8AVWdxyQVF5ErYZmiLaTdbUGaoXL
	 rk4e8a3aoK1rCWIiRRQ8zq1X8B1rkC2VbsGMnJ9EjRaNJjhYCIIynAb58Cje2NOMsU+N+
	 XzXt89MEVaAb4byCfd6h878n+SGQK615GLYXwW7xRwveghgtr4UnMUOY7QsSBSUzTkCue
	 LIowyF/dbJK6UXfj58H2lIjYg5TSFhsvwAVYE5JBBAr+Dfj2AkUMWTiaS3b1TcGvBBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
	b=KFHEwIwC9XquL5dFyg0e0s/3nutYQg0XAGzHKPSBT5BDAzXuC3P/5AVGU3TmUfxtf3sK
	 SvKurN7V1/DlKX+wtAZMmu74G4RMOSBXOLDozhtnUUjXbMdE/UnZHp2DVir6rT/CZLrFG
	 Qbl/+tzu3HfTuoCRkLtOMJCfsT6/iwjWP/bnj2X9a4HQpA97hAl/nO/UZvCCGOc2MNhSk
	 qUWM6rRVl03YSPJZu3aZtbqjbEYkSsH8542SEkLSJCQbWvVIrmdyGHyl+weejNqLnLRRj
	 cDfdy7K/RvtgYP5IemPj7hhVy6nXkDqtie1JfaSqEEIROzybWnp2Wl8iLJFFg6gjGNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAbEcECD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQeWxnyf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE74606A321
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE74606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAbEcECD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQeWxnyf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B6193805091
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:02:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=; b=KAbEcECDGhhgWbnD
	+wSbRAKgXARX1UdNdNa8JR0iJ82V5Lx+pSd1HUKXPGJTp/Kh4J4YtJfZY4UOs0y7
	Tqb+Fd5P4XaoJIB6UPljToGPLwBaEBMVPgN1jXKB+5XqW94g574YarVbP5CAoxJS
	gpc0Cd1awahJCzlRqgmmSVMKtN8KryVP9aHSLFfnjzsC5Tkvo1wl4078k/GRqIbS
	kJpJGNYX3ZpoOoX9mBnEwSeZ7gMtREGEJPpTmmwbt/tfCIcVM5AmupoyTMjyKM2f
	WhgWX80KPuWBtDH4QSw+1IpcmLaZZKNrkWo824Wby7qDij032pFVi+QQ4uq6lZQI
	pqESWQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1yjd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:02:26 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a17ec1fadeso10151241.3
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 02:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415346; x=1798020146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
        b=AQeWxnyf1N9YtAyzaHcds1KoYetRGsQ+AA8MR7EHcqRCNeKbt0NJeuhAdOS3qSmc0K
         wgLFn5LwVCKxRGyA1eFWohJ7H5yAof1/CRhnQiWT9HCHRu/v4Sxtj7jVIu6dd1SrDpmn
         YPdwmfOioqWKq0JcdVBQ/OzlasNbaePJGyhvJOGAaLBcmC6OADLjBxh785GXvCzJoLh0
         uTz7dRpUS1MFyE+16pxpnnzDUvhBwRpdZncsSemtSxtAr65G0imBzQaA8xFAsnQgjMfA
         pSByvqFUoOp539EN/GxXjQ3/eXfgNXUjQ1HS55FLndgAkg8BBdaVPJoGVlEspTgIFC8j
         FFvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415346; x=1798020146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PG4FZervWkgNbaJlMiLVG3uzwxmQeLc+JYQA5DS170=;
        b=N12ViT0ACIVfgYLchHnbSGnhw+oT9ROGTbydhXtSa0XhaxHX2co8/M4QzN5NwF+6gd
         NSUNDp4Xuk+IiuPRpQCpIx/24aBX3mZoEh2OBQmYaiKtPhUAZTgv0eNpjjTaAawU3cti
         4OOmDNA94XACk3b9wN8Qej5oP0tfS4pLmcaa8D63DPkGWq7gcOCful5PhDLYX+/WUCNy
         UIf3eFGXMTi/OyOVYt/+ygWc9fdMrcXcxFItoIRq5efFh55pt4v2BpVXYP8j7dmW9GtV
         MMc0J/whTZKcwqEkk4SjXOTH6kcW853MOcrOayF2E+LVV6LyMeG8Jh2MWVIn0CGV0hqX
         +qTQ==
X-Forwarded-Encrypted: i=1; AL+hErHxtgoMBLknbqXg5Y3xI/SfvJV06c5M4rOyKskUEYeVpdtQi27mj2apOqQ9Vn7318jf3A+tLGzJ8QM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWEHkPo1Qlu9Hd/rUok+dOIcXnhlV5Lw5Rt9Ynffigj11AUxRv
	cOnhiViAMaq0n23ISNzEyq3Kbp5befxl3Ek9bfCqY0zIq0r2Ny42K/7M8kbrbqlZ0BZb74Mg0ln
	p5t5ufngwFZ/s4vxcnMsD/CtPr8M6yr/8Fhk2liUem0VAB7ysVNeKYfb9t8aNzTs=
X-Gm-Gg: AZFdTZcaCpwSvrBd/ZS3XXoxuTS0PUtRBZi+XzJi8EW+2D0hpc6ZNRxp/r7gvKUd8Vr
	EzzYpolIgIl+33ISRkoZTmMCfUgnQifmq9XHmQIl/vEVJcgzNWwIrM57128CipH7n4C6aBam2VX
	+jK4oTy5CD0ximTWzbJy0o5qBt4hjeI3QThgWeQmYDY0d7XSYIvfFKJ9NwE0w2u4IVZt9qGSwIc
	CoQUNRhgoJn9HSZFOxfieWEZC97FIKuLGCcLculhN5xwbauDXhyYp6h7Lj8j+1vL2jAaI1dAjAm
	ShoSkXfDSAAQxrRx5VSq76Z6Lh3vzYNEoH5O0wNoc6rcBuAWgXj3eNw0Wq/YehjVhrJxhYFHG8d
	GMANPgOz8b6c386u99iEWaNzdpzkD5I8YDU45LmOyz/ikvXx+uoZ7oJDSRzfVu9fGjAdCjOZW2+
	dZEyMVYw==
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1234739e0c.3.1797415345734;
        Wed, 16 Dec 2026 02:02:25 -0800 (PST)
X-Received: by 2002:ac5:c80d:0:b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f1ab57a67amr1234722e0c.3.1797415345264;
        Wed, 16 Dec 2026 02:02:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm65203166b.61.2026.12.16.02.02.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:02:24 -0800 (PST)
Message-ID: <7b957238-05da-42ba-831f-85abbf09cdf3@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:02:19 +0100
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
Subject: Re: [PATCH v2 7/8] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2261b2 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=q-W_fpxK4JZfnsOTfVgA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: VOUku8vSJ9uRkDrvkt6-8TC-S_k049C6
X-Proofpoint-GUID: VOUku8vSJ9uRkDrvkt6-8TC-S_k049C6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXwvfsj2npqnZz
 oPqZPsYg8BceihSCkg87LV3wtoTulmz0hxRKIrFI617h3R5jCpJ5hSoEvXJhqoM9RTwpBi6T9h2
 sP5xqQe8W4z5i6w0SgYJ2tdo/XxukqM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX5q01+vBDIu2M
 4vomm4LKVz6c4ZxX/va3s8vzySJ5HpIp2OiZ/6IXWcv3tlbLPSu2PCkqFbdasLykVXihfOpKS2U
 ofO9lwSC87Mw2t9k/JVhjBNn609Zz0viwfdnTd5H9vXhjcFejMTRj98wlSskf0iRuKc4Yglnl88
 8hPJY5E6KIE3g8dc0NXCed6h3l1xtnx90kXrQg7pIl9rjsrGL3yCZq5QkjrT83IwTub85y7pJtR
 w/CU4wQj+TLv4Bmxz05FgbwVmk9VB6DXNrHhcQ+K7O7od0mSwnQIt20GWAVE3dOLPkFSgSlLv/E
 dNbmmj3Z7zhKdyPNhQjr3Nud/uFqtTRAmpjhgaPFO5HhdjGxoF1FB9hBSv4mwpxsr66/yAavNPq
 7q3A8vynGx1sv9gGOTz7YvylU/U06SR8U4IIhSqomC4c17gy1vbwMDUN/4iGjHP+wfVwclXO4vD
 7rxYBnPjCB4L+faBnDw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

On 12/15/26 7:51 PM, Dmitry Baryshkov wrote:
> The MSM8974 HSIC USB host - a third Chipidea controller with a
> dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
> described, leaving boards with HSIC-attached hubs or modems without
> upstream support.
> 
> Add the controller and PHY nodes. The PHY is a ULPI bus driver present
> inside the ulpi subnode. The controller requires the VDDCX corner at
> nominal or above while operating, as voted by the vendor HSIC host
> driver; the vote propagates through the USB_HS_HSIC GDSC and the GCC
> up to the CX rail.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
