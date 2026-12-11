Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994061;
	b=dLYEGeelINKMIvEhQeqE/xgGhHCo4VyVk0h3UPYT9R9L1hDyit/qeCth9aStF5e/c8t3
	 6RuWap9Wum7W0qviznQkeM/29EUyYV0pOKWlcwH21LSXcsM98BRTDeOmxg1pHFGJ7NVhR
	 6mq2WzxNEplL+2gZR6ZLjP3i3Cdy8Q52JwsEdZlcHZnnCXfSRvh9F8wLqbY/V5GN94Aba
	 5WRovewYaSjz+prABrup9wYEwsak+MjXRINg5pGHJtu7piCek0DN2crAltJidoMDxw8EL
	 PDeJQykE4VCSv+DPSVHAmOMvfTHD/xkt9uUe0ToW72wVzJx2UkCOdvs3W3v7eVKBjYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
	b=Ey4zXXs0N3o2Fj4FJtZUQVNmynLcWl+xRlA7kntPJJ3LJt50uV1N8Fl3ZEN1giEOTUVm
	 32UNR1SOj8/iPnfbdY8SDnnmOrEFIyh2WvD6kerTwgZbUlb2JWOgSqjLEFP1M3h17uJw+
	 Mb+UXvierzhFuu8bqZe1ySuJjPDLm57eZs8ba2WEAw4IAxCAnAyeMPf0/R9uEG9KZA7KO
	 yOmzI7Ct8jpwWZcm2Rj93fP7Tg+Oo/Pu1VjoUA65OAjSOtDy6MhzPeUiNZHHkiZXVwQHO
	 fGZEs14OPxtQoEFv92aAIKsaNhEUItxsYjW4pj47nJTVw0sNDmBEgOpCCgFszv4acng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vx0ouXpN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S43mX5I6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0038606A329
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0038606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vx0ouXpN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S43mX5I6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVWm3513034
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=7GIy998lxn1YwEZjlOV2KG1i
	U/g6cgfbZdwJso6sJZ0=; b=Vx0ouXpNa01l4Pi01+P/LiqgE3JHKrZC0Dcf3XC7
	zAs6X1cwgHZu+7PGJo2IqspikpXQtaAwC9ZYJWAA4VZlEhIhk0DvOgp5rONT0MPO
	wq0h8vI+7VvUbwlZdB/bvQt2ga+fKfEqjUbcE9oxUxS3zzp38FbyeJBV/i/26IKo
	cluU3RmebG8YXIdMXjbfuMUSCLxhf7LtBBX9HOgO7YdiVSzt3tlE4lrWtTq/4tDG
	yMC+jGN/eqa6sMNcgq1nbAOglV77oOd+/1P+4h0FnN7noY7Mgf6Hynm/ROZs+Z1a
	vY5M+M+xHCccckPogR9ssTzabdVRiez7nSrw15jpLH9MPg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbb6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:00:53 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923d6121736so18336346d6.3
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 05:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994053; x=1797598853; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
        b=S43mX5I6YJcccfdebOVWJkYlGUggLIt0IiBrbTvkumpP4bjVFzAtKC2xO6VXEz0sdN
         re+K+NG8qHO2PD4S+ipDw9AhUx9ft2T6XxDGksWInaH6CwICxOL/G/cUvTt3dwNd79bQ
         qOzEKOtBXby1wJ5iYW1Z8cOXy+qTG6E5+IaQ8TTJy0wXGrPydlOanmd8VM/ejJh8uZ2m
         jhD+d+pSZ57dEWxa90K7eFs/6iFQTsJ2zIQtR7ZtzmYcdbu89T/8Hh4lBzl8MhF17eQv
         5FUl79/bV33+yvbzdqkt3oPsauwlBZ+tCHA57AepFUJWEBYPN1l1wOWsCQ1BRTy2J32s
         9fqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994053; x=1797598853;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7GIy998lxn1YwEZjlOV2KG1iU/g6cgfbZdwJso6sJZ0=;
        b=Onm+EvM9MaCznAhqcY98ig1rP1hkAKBDwcW/S6fmqSsk0391sMP5bKwpngCds4heqI
         B96qRE8G0XNzfVb1nc+UBfx+swdml3gLe+0uSco9PdmFLdaHRlHHg3VeOJR57U86rKRZ
         BfmJoP7dAI7U44scu8XW044pp7T46olt8NnTaSHWyl3D8XTZQQ4MoAdUiFzYLovkCzr1
         /3P++XHk0ZIQgvutzvKfTvwaUDnXBwAPzqfwXtXW1M32af2kYVPEW1a+p+dwVeaKTU+i
         18kabmG+1BagjvoG3Xa2YqxsEWo953/UHdue/09kDt6p/dWkQGdZEZiOuNBvkgQajxNH
         s+og==
X-Forwarded-Encrypted: i=1; AL+hErHcyVANXS1XyIuHd1zf5Up+P1bNq+i9ZFkYaUq9kTdiP/CwO/X1cpGooVVlGkeXG98WJs62eQxkpW4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Slz8vtiwqJekka/OWM/AKp0CPmQ6BvSyfSIkzHXtrahkoGxDm
	OUi83AlM71fPZnxSUMjEefSQ/e/ua/O25jix0Hce0dRgE769frQOdasN7WJC9c+H/3VVzoldejt
	pDnXUedHcee3VQSREvuGuK+42+zo7IIY8+SSpulw8DS1JGJC0Fl0On5dREOP628w=
X-Gm-Gg: AZFdTZcgkwfIgbrBhGpGCbJUUSJoJ/ikJ2LEdsaWRpaWSB7oQezvbQgCTSYVeKkb8g7
	3c6CRp04qeHygKbopFz6Y/9olsLnAfKi8HuQbbSYSPQk/UtvZ0wkIT5uf3BmDmZNlqEirJgDg3r
	0cU/qAyuqGYoe8rSj6FgkmvsVm5G6EnfpYrQyRtX9VvUYTYxFHmg4/cf6m7tqmqxZ1aS/G6Cz4F
	LJ2rY+H0Nll1SITl3SA7QW9QtBC9SKHakhmp6J9x0WaDp5qWQH3VT4VfO55bh4JUXsutmyngwZG
	dvCL4CkXUQi9nQpmvXi6JcC6BZ4+Cfnh2K27JpuHVMbA6YfbrUXRsYq/i0QImGiGNa7yOrYFmah
	KpejVFTyCPAC2kGSDF8ib52G5IAjINo7Yy2u5huJ27zkyTpJ/dwLjXaT6JM1OyV8Wx1ybR1VF8A
	==
X-Received: by 2002:ac8:5d02:0:b0:55d:33e2:a351 with SMTP id d75a77b69052e-55e990a641dmr50167691cf.15.1796994053065;
        Fri, 11 Dec 2026 05:00:53 -0800 (PST)
X-Received: by 2002:ac8:5d02:0:b0:55d:33e2:a351 with SMTP id d75a77b69052e-55e990a641dmr50166161cf.15.1796994051929;
        Fri, 11 Dec 2026 05:00:51 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm51702805e9.15.2026.12.11.05.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:50 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:48 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 4/9] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <6ruqossyt2klynswkai7k6abfx32pwnw35sxud455ltmtpar3l@abr3vzrycpxt>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-GUID: pjCzVzxV1v8XXR339aeKKJNSzxm9AcZl
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bf405 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: pjCzVzxV1v8XXR339aeKKJNSzxm9AcZl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX68O1k99tC9Tw
 e8XEyYzB39b60lLLfP+P+CJIsg9Dt//suRPX+vFic6lBB4owzaf+DlB7/+LM4aPYEKChS2KUcYD
 1YhKFA8EzDQjQdedPYQ0Kzimx4YhDoFPLQqDwjR416td0AowXEgbRpX4ik4jyGyS+rd94pgTU4Q
 /la4irmFi7ZA4scezEWIhYsEHidq10wftSUfsk5x0bOzf/8cBc9JJxUrYqxxs2ScHuzDrxxi9sM
 FO+eFOurF2TfhE8ZUTU/M2LmqViob0dITwMjE/ugX6cAHek6gYTXMxk6JmrcsvfDLPfbnfeq3Cm
 NBLHFADYjOuEyZATu0+CsCiEc3TYfGUBGffUNFIqM9VbUZPzVrXT8/Srfcf/50Mcb+Wa0iS1tTZ
 fkH9H1q8TSGKgy71y1YswgSjTW3fA5r8UTe/QtAqnQjSlChK2h0UptGjn9pb4m2LsxX+CkWasP/
 C9XsZMCv202w00JKJoQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX5e32I3gbtdwW
 DdWn/rGsCjZ5G9ss9mFYZas3EY9DKcIm3vAPNaXMGKWiCtlRg6Sv/zArX1svx0LDyMlqOzWErFR
 kG0OoJ1p6mg/eL2bCug+zp1UkpsMCAM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:55, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
