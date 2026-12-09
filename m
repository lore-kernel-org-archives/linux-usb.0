Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831164;
	b=YmaN96Uccf3gxziDhjw1shB8k27WkZFlSvoxJiXYRw39chvHiHePHJXnKBtZ/u6eYzDb
	 2wafFCUOiWI8MmXoESnHUmAaGp2n/t1zA+/lRYOxZ0bIKXg6/OQ8gaa9/GXoNeEBmdveM
	 kKnXJsD+oTTAUwrXRTEpTV9rcnOJZ65UFKBqQJpcw2XUIPURtXDqbSWz+0EkMj+vXsZKg
	 gMWYM7i7zl/J87ZTCRQGG7sVO/rCopuYfU88HtvZQtjQDu6kdiNzDa6D39NwfB9LyKPpp
	 NrM1SA+llmny597o3D2mulnDkTgaig1I8jGRSrVYpncazpDv0gPQid/vz2NNqcwCr5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
	b=u0Mdm4/ibWVLwcCCq4EMR+HuHGG0S6pbgB2uHdq20YVy7XXq7gxcMKt7Tsku1JFp+in8
	 iW/vBoR/aP9OK200lAhcmU23grBRlEJYftd5kaUjzdGN+lW6TMN8GJ/NGaKtGhpSgCwRv
	 0SQC/of4tkKronidwXDs+Eha81cf1gFCKSdRvCEKtzqZXooNIWbGWQA7YjzsyK+b5Wa7u
	 fbMpLmyLtaTJ/X9lzlHglbebeRP3sUSIHsPCMgPd1ggHIlHOYPMfIvA3J90lIL7FhcHCB
	 uKd+P0CuwQMvPo/BOxmh75vf154IBuk9J46Kx/O+iUYalczv8mE4BmxR/0TJLckdw7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MT38cNjd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A320606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 15:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A320606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MT38cNjd
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGBj2019486
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 15:46:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sxTGXALZJ7JENmVnMdzvft1K
	sGl7ybtEKAf6b74A10o=; b=XymdgO54A2+aPhbf6f90dxTk4IREm5Rs+uEjKdBV
	uUDgyzx+FBjcQ/ReTCIu1JutkB6onyiYTvJgUf0rfQyMZ82t3q9MUfSz8C/2fcOF
	8b52XlamnutyPWFuPDFLUDjlIoj+jduKz9hE44RqflW2pFOUdJTEsoYupoPdfcpY
	hlQqft0S68MsXO/NB/lt3fj4dJ1Km97Umb0H20oOfOHPbOujbWL8pPMhipO756s+
	LaoO326TgrDGuk1KSGYw4WEpmR4KvA7698tzLW4AQvYWlfBtpHYITUujYAkdUnPN
	Ymv80L6Qh5KPRg+z6hUowHVoyQmsEDfQlbefPlhDbua8Eg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn8f67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 15:46:03 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363b06bcb2so21894131cf.2
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 07:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831143; x=1797435943; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=MT38cNjdvT6hSISAwCcRv6knB3zfd3zh6OzQ8e2dbZSGPMhFwMuxPE6Q9s7xiiBDyT
         2yclPeoPArM/6V4HdgbdocHfSuKwvfDhcw2tVU5HO8gXr3N2w+Gl0JfRTstYoVJZqvg0
         qr4P5LnPGst570oSm/lcrMKI7YKoLhC0jXVLYy7AWHH8jnDU9jbVV8pxweybIyOXZ1jS
         lSQud1xCM1yHayw7HSr5wT4DY85atMfx2Tpsqqskp/tMGwquuuQVhzxgxThDJQcaDBr2
         qaZ+A65LbG1gBOjoYbqOvTqkJSBhsw+LPIePWREix6KX52eukdzMMG/jdSFEZeDnGLc3
         mfpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831143; x=1797435943;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=CbY8TSDHjbTYyiOBihBit7r6Q6UZzWRUELcy6DNLJpHYLmG+ZpO3Pi/Kuq9YWc3+1g
         N9aMNsynbE9HIWCakaAvyuJmHToDd4QgV18ZNq8IFFYPhbiZG/N5KLnCr3Q4ShJYYtGk
         mHLAP8fDv6BcBINcYosZgCyc/K7ONTxHrGcsX4seuIn3WckjEEjwNZvnu42AGfJXc36/
         mZfjsw4jyvJVOhT41hiV5Jqbvk8ojAgTsfYuJoUDgK5Q381YHv2lCAIbjc7WHm/z74IY
         6OiIoIGWvmx+WqS1x0PfGmLn6QhZ4xhTI7TiUYaPeMNzW1rnAce8oqRelcc1rpwloM7W
         x95g==
X-Forwarded-Encrypted: i=1; AL+hErHzFyewf8XUdanHMoApQhDsWQJ6JRqakMsZ2l6vZtv9GSuHQDMO1/Ua+DXm9cmHQyC6hWWMpYhaYBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7rLbW8aPghLL6MqWPEM/gC4fS4rHCXtzxxwocGxXLKCSd1ziG
	sqTM6O6pB/wrD1n4icH0d6EWVRJ7twwCiF2tRWXLBx/Dn7szjJBCfrfetTMs7EQZ+CaxS+rbs9P
	v/fA/ztjPKZDNiJRxvzjj7Q2Ds4kTl1M+b9gifneMEj0Q1LoiABob9gugP8RiCwo=
X-Gm-Gg: AZFdTZeyidQid2sBXmBjaI8XlY1ttOSzm+zQjHWDj5PztTOgW4A8ui4lDne01hNNw+H
	sDCfPfA/kl/CBn1cPjDWDbw0RdEXFGnN9r/Pu1pAmQB5CWgmW5d2kkh+5yapefB42b83UktmzeX
	pVAG9WRgPiFT/1IrXoxvjNJrNUxbTmC6fU3dBL0J/AGgwX09XA/V5rPDCfGNYoh0jXbbRQQZtRC
	RPwuuwj2iFeNEiG+F52LafaYmsp6TTn74BO7MK1zm/eCHvTfjpFmY14DNjMqouljRUDyrOMl3wu
	FlRFiw/RPnAQHWhBqVtHiGJIUWg/HXa7XgOOsoJE02TNL+52n7e1Kv5pt0g1c+0aSLpdsnaQ0D+
	60zasAH9otplNe/xky1YjJJ50NJGUZIXA1/YpQGVLUE+QUO6OyMESPA==
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41900041cf.46.1796831142452;
        Wed, 09 Dec 2026 07:45:42 -0800 (PST)
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41899291cf.46.1796831141874;
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed0bfd8sm51769655e9.0.2026.12.09.07.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Date: Wed, 9 Dec 2026 16:45:38 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
Message-ID: <axl3oiFRf6zPAylk@mai.linaro.org>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Proofpoint-GUID: iQKLh5mRhvEFq9s6Yg6kDb67cc4f011H
X-Proofpoint-ORIG-GUID: iQKLh5mRhvEFq9s6Yg6kDb67cc4f011H
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b1977bb cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=FpJZ3zaJYtZe58H0xY4A:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX4CounZiqQiU4
 tuej8qE+MUoIkv7JOK6Y9AsAU8edlCZvt7IE7VxMunuN+jXheZPKvW7qjCGZFq6qecAWGK7kSvD
 WueRbCm7+wDuX+aTXsbV9FlTVx+7Lg0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX84TxIFXFVJtd
 h1ULHJlZf+0LMyhLobtwQcJ2kd+fmK0Vml8FfaKHJQKJMIaG09HtR3jIKe+uIGVOKGHrlDygCYk
 2XPJG5y9p1QZ1veLSBdvgyH3beq2VYmxpqjHQie0cA0+HnolKnr3jkyENv/LDRoZMMb2DFwFizE
 1xslHQo3TO3SddEosRK9cRUTl7OEjPkJqhPN/DNwmfZEsxLjz0CGhBS2ef/sYp0aqNwqET1aU6G
 8MT8765DFrz3qYj3QixMRwNeDvLkLf2/POhyOwqPeS2Lfxu7D9SO9W8UFWtCWSjvIydvPahcIKB
 sA2KZ1n+j6cdXhmLCBYe72ra7GPtYysTEM+FnmYSacGIAQhwuQcEclgjP4RunCoE1yoe2B1RQVn
 aAOIvr5fH5+/JIZS2nxQ3OV4pvoe3tMJcAd/lfT75UT07sPy5qWcsFbfEvTfAEg5yZnkHFrN1W8
 mSt6hBsDFvV8+34rsOg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1011 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058

On Mon, Nov 30, 2026 at 01:46:21PM +0000, Stanislav Aleksandrov wrote:
> Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---

Applied, thanks
