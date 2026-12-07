Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662451;
	b=HNt8eabkoC0WyLNs/LDsBeHWYX76kFVQ3fH6ommsZpY8OIKe4b4XbhrfVoM+HUDRFcmj
	 jq4QXx5HTTnBQUj20RPosd9Q6Co9+5Wu7d4WOkcaSnpfLBoahJGjEhuhwK0+x9RiA156j
	 ljhydke46KxiQE4OtS031mYr7boxmMybJK4qA56vb4E6ZCW2n7fEVDbw8N7wft4WKBCn/
	 HDMtiQB1bXsAsk3rnmDjaPOD1+MD4+PurtohsIeusZb+i822LXrB0dGS4FLCjLNk2INrF
	 LQfrs5TWUtpc9CJUAfvKuAAGjC5KM1f79KzGgT33v0K+8OIXCz0J9IKxOcQU+5ogF0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
	b=T2fVSQnmxlPbgdur/HpJn0PL2tzMOE4mBNjwJ/V3v2X5sPX011sfoZg71ZuGX3gFQYx0
	 +cqt3Sv1ELU5hts6OnyxzLGEBg6LE7pW/LQoAzMK3pGMiJ6DYr29qvBC48W+lH8MSTohA
	 ixN85YFnF4ZeIncMgwKAeRZNzchXZ9jY9sBP/KWArjVhVkEvqjVdU58r6odI2vRer8PNW
	 598hyuMHGnXUPUVX8n7KYyukc+4zt9IMiX7rpRgR8hr6ZbKoAWSp2jj0lZqzRDY9jMzdO
	 Funy8PsY1GIPq1w6pz0fdiqfE+m1DXe8tqC4OssKyPr8Jy02HDyDwxmz1o/iWuhcJHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATcxor9l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAy6RAYr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D34606A322
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 16:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D34606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATcxor9l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAy6RAYr
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVQIj2339220
	for <linux-usb@vger.kernel.org>; Mon, 7 Dec 2026 16:54:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=; b=ATcxor9lwJGwZK9J
	2nxzcyv+dP7beJkZ4gF2Zz98Nu/g9vYL8Dh9AgkEW9yt7393XBGk/CrvZsbo4ZDZ
	UujqqL/AsF3Trr8w2x7qdNHVDHXrm8876Une3I5hZZoK+l7ezdp7c58kHTSVe7xk
	oRn/Wm59Rgz5uj1WrcmeYCyLo+GOWR6o4wTbIG0OMof8wt78DKswb4qFKQ2/4Lbn
	f34kD18nBzLRT7q5FNDyHyCtgRi1dAL7cY3R3RFtTzir6oYshDZq+MtSlitRjqS1
	S0IJSisY9/zSVumS4xnE/MNwS3CR5AXi8F+SDck6WS/K0BAPwcLjYKTJxdY1Bxl9
	YVipTw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqshk7n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 16:54:10 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53630cded29so6522011cf.2
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 08:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662448; x=1797267248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
        b=gAy6RAYrSUyq1BPhCaqegSAgSttD8/KQlXUTzBcDnwS6wRww1jHpNOJBbt4zpwGvl6
         KIkHN30xPhUiQzXJtWRoIt4pbLaFwWIa+GjNyW+kdXpKwKspHyMWaj0Xwa3DXUcdjTqR
         IYOrHSwQuwF3bD8ZaZBfK9dMg9HvoB+ea5/SfnOX3GbD+RjyaYnMSTCP3Eu+q5/TIdQH
         c6P67VM7B6ny5aOGVSys3Bhqu6KZ74lmJNIEk07avE0gMQGasAk7JILc2jja4NYGadcP
         Qao5oubgLncTbDANnuWt88WkaTSAEsmqnK5SSsvWtpCVzuiUeAK0+tacboPXPBn/mpsy
         us6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662448; x=1797267248;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPZP25CcVyK81cxdCSnoANAee80esnyQ9D4xirlBDaU=;
        b=b580RYBkJbmZReME7ILy95EMVVW/mV3xjat75lk24KoqaywJgtL127bVge6Nk+xeYZ
         U9LbqTIRltR6B0AGPQ8Bug7sxtqyMXzCpXtJ+bwOzvEX5otL+bRd66YlY3ld7xBKuBGE
         7dE1cZ+qtRXw4aIXDrcyfEKlGsZpv2Ur941FUenzaQJ0ZUpdcs9UIywe4eb0diHdyFs/
         PIDlVg6qp0uazy6eRW8tL23dCaFqE+K/Yy/4QOCBPRxNCjnw6jjxLvN87BK5BExhTPLW
         Bf+LBdouNM5Kais9f+oHRfkGv09wlLThnKN0pNxFi/jNRkJXrcm8looUVomZWgcp6+PD
         k/YA==
X-Forwarded-Encrypted: i=1; AL+hErEiHRoKVxackZfNVNkR9s0eNbK5rq4w3HJZ7YPOjRYvZYHCvu0iQNZNXBdNd7LczrQhuazR/gBxuBA=@vger.kernel.org
X-Gm-Message-State: APuU4Z838zeOL9F2QSE4PrjgXGJ7Woq2uentqJLF0LIYxexP6Hrdbx54
	XRi9elEWukWBzmhno9NK03hyBN8E2QL8BMPsMr+mHkSP9XL21CGXBR9Qz/6OlPyDRUXBhBM98Xt
	MJcZOOjwmiAev+lrqca/PsUbiVIl2n41Dn9xIcyGTEKJ3kJ/XRJRtLMGiUJnQsSw=
X-Gm-Gg: AZFdTZeuSAjkm1lKuOzoppvygX9iJrSmgEMetQJdXl8JmqFOL4vYEGVwxao2Ndp4jez
	swHcN3eUOwTze+s0rgJCwgQAeTxFv8cazUDYuM/wD4XVoeBB0eJ8taeinvY900ACAwQB1q8aFBi
	bjZd+dG7Mc2CjhtxXfW1CxS8l0Kjsb2/qb/0G8NYaD2e06rw6V9QEAsG730dWkU3kpX9VRG8Fj1
	2KW7Hhca/zVAVthK6kr9CQPwKGRSxSOl6ZXqFRaCwDMB+GW3eT3L2O+LTmyEp6IfwA8cb2z8xK2
	3NgI+hYtvVTT2Zfm6U28Y3o4cwVinrAPq9BbPwEosi2wJ1A0gcWpqUv//ygMWupeOcIPstHwwvd
	OfxyiGiccDWvN6ucTTaoMv8Y+UR9Q172mGQxmjyrb4D86dFN151hre46bZhdmW5+VGUOTdA==
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr96206161cf.3.1796662448173;
        Mon, 07 Dec 2026 08:54:08 -0800 (PST)
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr96205721cf.3.1796662447680;
        Mon, 07 Dec 2026 08:54:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c526c34fe9asm387456466b.57.2026.12.07.08.54.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 08:54:06 -0800 (PST)
Message-ID: <f2da193f-4dbc-4c22-964e-7855349537a3@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 17:54:03 +0100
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
Subject: Re: [PATCH RFC DNM 09/15] thunderbolt: nhi: Resume the domain if the
 NHI suspend op fails
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andreas Noever <andreas.noever@gmail.com>,
        Mika Westerberg <westeri@kernel.org>,
        Yehezkel Bernat
 <YehezkelShB@gmail.com>,
        Mario Limonciello <mario.limonciello@amd.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, usb4-upstream@oss.qualcomm.com
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-9-a9b45c69cd38@oss.qualcomm.com>
 <20261201074451.GT953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201074451.GT953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX2IPXwmUig4dq
 5Hr/wu/S0Qh3xMt3FmJ5AjD6VlliTzu/T/sudf97yAbkRhkmfS1ab3hPFS1DkxVYJKbcdfJK4ol
 QL9tLfyk3KIyBE8YibZ6EMUWG7bKWWk=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16e4b2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=zsFhGrHt0Tu_1ruGWhUA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: vacRxbnQcuKM0ypXqEWEEj5t7aN_2wnx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX8Pe9FB2zEslb
 G6I4dxsAOsrehOtQ2D1w8MNN73s2TAKyOWVTau0MCYyz1exjSvTsNrVZ/wMRyj60jSpiJmqL7IR
 A8HniHwQi4pwc/v3kmPzZCdxlXjqWvVAycEZLl+NrAs1sremSVablkjG3CqdbYNcXl5wCmw8vLS
 dfmcWHxOaH+ZtF+ie949/qcUGVIuezuikJfjUoF8G/8BJWgRpgPpm4nYsGPl0vsEHnWuGF9RBhj
 WZWg0Iq35xTs1jOuUe86JA63Hv4rnBqNLLTtEKH/uL0/Zcfik91o/3+xz3nyu0SIu+H15LqSTEg
 Ti8UioWGgqzQyL6eJljuOdTGG0+SYibbP0E7sgJQJR+539LjxbD01nH0R1F3AVBf1767T1fJQUA
 oqv73ki2QbE67ElYwxEL9iwAduCa6YoGyOk9iH6fe+mcbTvcgLbMwX746h0YKIojWj//Dd1bnXo
 vQLSREP/JR7kF+AEwfg==
X-Proofpoint-GUID: vacRxbnQcuKM0ypXqEWEEj5t7aN_2wnx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070057

On 12/1/26 8:44 AM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Nov 24, 2026 at 09:01:38PM +0100, Konrad Dybcio wrote:
>> nhi_suspend_noirq() and nhi_runtime_suspend() suspend the domain first
>> and then call the NHI specific suspend op. If that op fails, the error
>> is returned with the domain still suspended. The control channel is
>> stopped and the switches are marked as suspended, but the PM core
> 
> routers
> 
> Note once the domain sleep is started, there is no way going back until it
> enters sleep.
> 
>> treats the device as active: it does not call resume_noirq for a device
>> whose suspend_noirq failed, nor runtime_resume after a failed
>> runtime_suspend. Nothing ever resumes the domain. Hotplug and config
>> space accesses stop working, and the next runtime suspend attempt
>> suspends an already suspended domain.
>>
>> This happens on Qualcomm USB4 routers whenever the router firmware does
>> not acknowledge the sleep request in time. The op then returns -EBUSY
>> with the router still up.
> 
> Is there a reason why the firmware does not ack it in time?

Mostly PEBKAC. I think we can drop it.

Konrad
