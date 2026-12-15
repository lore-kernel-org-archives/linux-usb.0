Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338127;
	b=t1mEj4Zf5k7977bxamaqggLspfDP4WPI5Y7OoO6Zu7qbX3G5ZSX8rLKjTwyT3+mehCHL
	 mcsMQKjaJbUoOl539Q2Yfx1BVVh4HPmnGAmxI1zLy8Ld4Qw95x10UM++RuwODvnZ+jf4k
	 BJEWs07bURwdIhKUzWjstmYMWoFaHSViq/79d7hgOyE81D+DSJGrdn35xoIj0EECDHvfZ
	 4vTSuiIIGV7p2FD5C1li0dmx9bEAlvp7H+V5Unny8gM+RmYUC7GykxI0h6ViB1E5zEGnE
	 ydjO2I35iepN87GY1a1dp1rCOP8T7UAg0QoMaEwugNZdrCZggHoga7vA8vFNK0Zjc8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
	b=KienQDJusiwz0gO9kzHgK39Uw3nE1juqogKSZSjaGlG+JEXnvG1NQBih6qspfgIzEKL6
	 8b9If83QF+cNInOA8ulbxTIFME0azWUbKTb759jP5t7gEGNSQz5OCPZhf7B7I2hLWI02K
	 FS42e8R9dwTj6i2NL2TYgIITag4aexzOZC+j9rTrBIYElb0ZRfIOVYE7ckVx22HauEnI5
	 kP9Y+fW2rLUZpBX/2hWyaiNXALtWoLATZ9Y1AyT0/d1dn7DXy8PMUu1Zy0r2GiBAFrDfS
	 AgEGnhxUMziElsF05BdTs1Le4AoeiZXrmS0iMcEwWT2O1HdSC0VlA0Jo28rp/Vu72Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyY14D1F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE25606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FE25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyY14D1F
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCPjuX3917663
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:35:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YD//LBrQTM6vPfjIg9YEM6zB
	ImR9UcG4mszQNvIYegQ=; b=eE6QTtsM33Rb10qHw6VZVhc6rMlIZRv0amDDyCW6
	0Z/tWsM0Fgq+ii6OYB2yq3iiusfyYwxu56uKT1brriiz5sCiEnwD+GPUAquScOm/
	0HbHIsFP/Kl/r//3vvnRNH9Ly10FexuAbT3XcNMyx/NTlo46sUEzSVbUrNVAxagJ
	BHMOvdQWY0IT/scEcHCepRAd/+mjra6ijzIcdRTeIr136WWVevDowNjNWtjxlcIK
	MRu3TlM61lJi2O1Gw2sERsWQhDKKbSoC3PIu2qkWB7dWVkjDWGxB+uWwffb+FTDx
	7VRrlNZ0zpibvpDqIInGqfbhdp6SdzDNYz0G3mupehvjCQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsd7x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:35:25 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602169ed7bso13596111cf.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 04:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338125; x=1797942925; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=KyY14D1FH3NCcudne7YO06aoQrpOhBOUnurFKC5989erMglGGP9gCGa4dJVe4Do5q5
         ZbnPu/jdbXVzgC1taqLNOsXhcKbLkv1AbavZQlqbjTOu7DUwiYIi3/rupEqHja5ob/yP
         vDgN7grz9ZNWK2kWsX33yE9jX3O9Kjuoqi/TGKj+lKhFP9oO1hU3p0vWWewfxCS7gBN5
         fWMRMtxgKeBFMLprPLyZibNNIPrHwvn/HRAA5X3131pbJTnicHjsA9dT7jGa2jxg4M/g
         sEl8vSEkb2l3NP2c8MWHhOfi+g2DF+EUfYpGnCokjgfBxj5pOFXyoQ8P8IjODMzxY6DM
         lbIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338125; x=1797942925;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=egLQZq/vtQ5WNnJoCFhvZdgWxn0UGJ8pvPRRdZlBTcqewL0XjrlLIFCv0LgKhBgMvE
         IUfcKuRuuBGfkUoGoGwi6VyH4SMJ9GdUYJRahxO0mA0OyhbuZBpjgf9yzy/eoxaiyR9T
         dBi1xCSnzXwrHl9RUQU4YG9pJuziL3cHMeAVifzB2RdC+0VDdh610AVVVoiW2azEvPja
         rCnYphtL2EwMPH6E1wXW4z++p3vyvHnLuJu2Z//dN1+SLtj2BsBlCrvtV+IM+VS1r4aU
         5S+zao1bq1Xr2lcShd4lhwETyZMXDDd23qgaYRFYtSjcv3KGhC2lETEmBN0enNQUGu/H
         tW7A==
X-Forwarded-Encrypted: i=1; AL+hErH8or5sCNeGRhW0VJoWDMDUhKkswCkGNEA57m3j3gICP7NMrb3Jn0z96PCR1+GCoHyFlPD+YcylMB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8hZ0AmQSgGziVVXxpL8i1+SwVHQ6vBfFYt6YSMt7ggOPIRX04
	s0z22rnOP9wdTzjE/tXp5nRf+9cwfOnbMOh/ATI3s6Cb4N69JnSd+Dwtzk9cawIvkeRFwoPAemW
	a85qDYRmoPbXJy+oE8uGfv4p4DjC5rtgFSW028EtEMLANSHZ0rsDUQCUwXFkRbxA=
X-Gm-Gg: AZFdTZehwTK/PSQzJy29VTPGXkltDhCZ3OMYzUgQYoBJDtMsh1CwqfTwziXFEmrBN6e
	SpFbp4ch/5Lfv9TSK6Zmi5DOBZMPOQZzrcIGmQW8sR6smDIeXLUtnnn7nezYVhwtfoJxYN4tUF4
	K2HSSiNYnUtod89/XOhaApTfqJrimbzGu5cYmDxevcacs0NkIxKB0HEkH7NhYtd7gYwDogJ7RHx
	ROU+KHDsq/n1+Mkk9lDU2kwX7zHyqgBasxDoM5Stz/P8fosrqZw28FhNkNe2MqV664JD3stRljW
	Jvk/WkTGdpsefYStJntfdxsTk2jldEBToRSMzTirDteVhQ2NdvqtK1yDGgsZURyUFxPF8UdL1vv
	mWvYyU9LIwRS/4FB+M5wsx1zUKXkK6/hXT7PfGuy+8v0CRVFpX1gnSkxjJYz0fDz8q+AnlMa8IQ
	==
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27484271cf.70.1797338124843;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27483651cf.70.1797338124183;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm42987865e9.9.2026.12.15.04.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:23 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Message-ID: <yyxepecgjfgp6pwwocmzpvy4y4kdwzvlvkuhmncczvhpqxirxt@rybqzxuhmlat>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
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
In-Reply-To: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Proofpoint-GUID: j0Xur9OkJuWH3EnCEekjOroauAl34Z_k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXwoNHCtj2LrOH
 wlM46OGzM5mcAPQnqa0U2y/RSrEXvG1htlGSD4fSvX6glorMnjSopEzUrrwDNhQ9VK/+MIeeHJJ
 bMeSKQD1fcP09TLx62UO5iUn+I9X8Ic=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21340d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=gef0e391dJ086drW15gA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX542Frtkp1Quz
 1tNZWzCXiie6sKcxnVP8YCicuDhCUhpqWMqFVYGJkJ1GzWUlQV3FZ1rWCChax8LIQlmjbtdbgx6
 6+fo8xpL0eEhTwOdBTgwT+DZUPVlACmlq7ntsjPhVLR7jDXXpFbDP2JkdeHP6ynreB18HMuHOTl
 i1HzKRglZ0LrnkJ3nbaRq7eAsmAsvec4zd7YkwzjqET1yehIjOXaQK7o0yBPKbvFSwXa67YXdR4
 URUD1Xp6n4A4idtuiI4Rap7MlABvSH1Ukm+d0UJwry2Zr29cod554aF88LVaPBYuz68oDSdbews
 ovHGYC5AjmOQlApfsS1Hdvnk38k/qYnon6T3Uzt0vNto+iGN9aFBDpOs1qK5DAS5Aqt1xH+oIMq
 Hp74R38fg8JHV01oiysEivGHoGPzEg==
X-Proofpoint-ORIG-GUID: j0Xur9OkJuWH3EnCEekjOroauAl34Z_k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-10 14:20:50, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the model and the compatible for now, and the rest is
> in halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
