Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993992;
	b=sZz0NWNNEH2J+8jDRJ1Sc3X2CDA34KKZtrSVoiYOXCThF0WRaCfVg4aKii8CgnGYfqAo
	 1lWT9wyOUeQI2OvPEUpfoKu+NyiBUs7GF3xAfiCTwZxupj/jANzfj/F5/8YhfXB3mxhsX
	 TAx6Awa5FMkraGdpV2YypcHBDepp9sYPlAi3zfh+af0jb29Z2yF3tXtr6Xgxhpp7Q8x7F
	 9T7ey6UD/xAbYSjWv2ITgsgrjabi1WoDZOpsDBbprI8GnCy1o0gWepsa8HoiTek3lIo8l
	 wHWVgIEQCAwOL+U2QGqXlM+9BR/zic1on4936/GV/6H79tewIhf0WvzjCKKw47e9GCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
	b=UFB7dIHnOyjDZrJOfdJlAEfHRL3MMtSvgS4uhVH29KEocMxjWPVf/RBAfxjKHeZ1nkWf
	 2i1Fifm2GPRL466koHoQFfcIGLg5+JoQV8WllvstpM1ulfGJG7BvTG3h6J6Brq4u6K3Qk
	 0U+ML+6m6qcChFbyNw3ypOipx+tGAOLyRZ8UJsYPWKk3EDt42oCT1XbTLyrzEb61V9MJI
	 0fO3r2508nk64kifzQOhJBMslv/6adHbHoYrblNrX5ZtMeupmUun7Co+pfF4esJVilQsg
	 Dhm4G0P+xZisSwf6hYdq5valOo/z7EC7GxL62F936VxUq6tyHy0E+nH56SQ5GCdO/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oXNyslaK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AN2lhdiS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C6E606A325
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C6E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oXNyslaK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AN2lhdiS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p59k1483852
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:59:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=swxVH44UfYIr5I869WXU7zpN
	VdZ1GToKwBQazlq4Cts=; b=oXNyslaK7fhMxPnIlGF9Zm8cL37plxoF6kccEXcy
	x+rBXcPiuvCin6rQGH5Z5xFZOg5UI2QzhrKNgBChoXpch0qZd9ZqxjnXEel/yWiV
	7/PsS2uK/e8pR+QkPmO+S4KoEzGd4hWAkkxo3tpnl5m16UJEwZcgNuGeFNbP9yap
	uz83xkODkLsk7J4I1AxXcPKFAdePQV+NO8L4AAomBVWjoOhbjzGQiPWbbgfxXguX
	0jkvIdrYTS77C/sydd4zAMrISHCVfTnIY+bhfCsBgUfczCVL7hzYSSvqedVM3oMY
	pxJHtPYT3sf3thQ9WjFcJi2ar8o0RvF2W4qxslpASl0Pzw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhbfq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:59:49 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2f5f1e1dso9474491cf.3
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 04:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993989; x=1797598789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
        b=AN2lhdiSpoWY4hoEwTvYqeqkkh7PsAMeY6XCIH7h6p5XKFdXFa7iN5WnEoJKDtBDnO
         Lk84YrTxUaFPZ/zWdSu8GUnB9TyQdYfomk0NRH/lINf7h1iuHQ0sKqvFmO8UR1+nyE+d
         WOXnLjJhwrSV1lYveYvRbhPUDHrpf9pF/o581ih0/PkpK0A67Rn+QeUQ+G60yCGe7zFB
         5cOKWFw5gg3ilcm7LLiS13NMmz8fDAbDnphqvVlse/hMwaXU7UgUdjnJh+CexwpFH7yh
         AkHbYSBW9WgvUtGc3m9gumMJ/OJ6bJ6QkjnPiVGedH63YIDLYOC8cNhCSKnlTlu674UF
         PDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993989; x=1797598789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=swxVH44UfYIr5I869WXU7zpNVdZ1GToKwBQazlq4Cts=;
        b=exNPXq2veuew1jo/xFUH6N40tcVnJC/wBOoIcfwA9UgbeVBJuWBjaKUMlFkk0qr9WO
         GZt8JBof/4jDB/ffsTQjT0+tWoQHC6xAtgVmeu9Sg6kIghJ5Jc7OQulH2U3O7kaAW1UE
         h+FAUKSkw7y/q/iWtZG6w6NWOiXI7YC5L3TlHbEhZPn1Ir3r0K+jT2+NduTlMgCqswd3
         EqhNYEznaobZNLbrc/zWOE6V6U6K6VK8kHLA/uJqUJs+Kh5Z680EF6hi3BamAEKekjJ+
         8y2MpzCX5A46BtCxH12BvX17QVj4MKs85klHlY+HWxhJp89c0al40IrWBy1G/8PhcYmL
         oPQg==
X-Forwarded-Encrypted: i=1; AL+hErHU/WCFGVoGZktKHgec8Khm0EhU4CMUi3O4bezV8igQuLhw3X4XqvP81YEO6biBIF9UNkJaU/bWj7w=@vger.kernel.org
X-Gm-Message-State: APuU4Z++bZ1cUhj1CdRXJKjM6YCeFJxkB9c3iJbpJkKO8RamlxWAcka1
	J5JcaauLkpJ0Kq3EyRrORTBpMJtlMk1/7O8NTC6hkYiOPRa4ZjOQiQwXPi0dYdVYxWJzqQJ+wLN
	eCxj81DL1zu2P+2rhl1to2BllpC0MiZJ6dkTZuqAxTsEtTKEHHO4jSqeQehlUx3U=
X-Gm-Gg: AZFdTZdqSvyrehvnKTEJoGtl57sXDaElO8iv7hwcRmvign4BohlnIIxiW65ZPKqXHRT
	II9bxFuRc8D7nR6psttO/FycAQ048JCDo87BeVgp7GUEMppgDyhYfB5RFYoKHFlBddpH72zVDY2
	8C4yegwdCqYz8cCxrrzVuJW/u6q1VRMGkKso2WS9/Q80U8NCMLVcPslhegw8fMXVwjl3VbDpmkL
	1W/4ykLwUFoaEKZmkWsv9NvkIyeQzEjKrHFTJODpUyjhaZ1JN0/x/uPIGktzfK5fjtiHwxT2NND
	F2T3XmtCmZUZjoBvJRuV3pmClbbARJgp9ezauS+LEczTcW8chfceOfmnw1gO9DMuA4OD9IPirac
	IXJUGfIVyTv9aBG7Pzw5UOmdeXDMNZr5PiFl/zt6CLGSPycOxDrhQbtsU/HxLod3Ec/oxrQupmg
	==
X-Received: by 2002:ac8:5e51:0:b0:55d:74e6:294d with SMTP id d75a77b69052e-55e990ee942mr44827991cf.22.1796993989138;
        Fri, 11 Dec 2026 04:59:49 -0800 (PST)
X-Received: by 2002:ac8:5e51:0:b0:55d:74e6:294d with SMTP id d75a77b69052e-55e990ee942mr44827511cf.22.1796993988483;
        Fri, 11 Dec 2026 04:59:48 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d559sm44327525e9.9.2026.12.11.04.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:59:47 -0800 (PST)
Date: Fri, 11 Dec 2026 14:59:45 +0200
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
Subject: Re: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
Message-ID: <2cglcopo72dbih7dagkowkdzkoanwoqtt5xe3tsr5iqbaqdhbj@uvy7qtqxwgw5>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-GUID: f0T_leaFZAv5FhL3o3SeTVWt5LugXjtp
X-Proofpoint-ORIG-GUID: f0T_leaFZAv5FhL3o3SeTVWt5LugXjtp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX7LrWHzcTqcQx
 NpSiYwicr5MEPu9yxyH4U70Gd3lJuj3XfPZfS4NErvzotK+l2p5jk8DOjmzWBUIs51mZiHT6IWh
 WvDo9XhmcHs0GpEbmlWK+sU49HUa3/IYTbu3bcDCz09oJCGRh+xBz2krBkotZKRWJzFJNlPwKz9
 HTb6wtwi1b2L9VeGhrGaYrEODw1OHaftQLz2GZLPSI8j8SxH/LKxAAlhQOGGSI7/Mt+H3vp+TIu
 Mp7ElmsbwDY0CLe3T+nKrY1WaTbOEtggrwKOJMGj1GDgifFoMEae/3eEA0U6djh1nqkv9bSxm8R
 UW3dvOVt2SeB2xlXvCk2nFTtzYculnIrf18pMIgQphD3DVgj3YlxfIkQ3DNaapvzc4zLCuI0kjE
 sW0/z7GO+vxpYxgP6N/B0FiKtOVxMS4y2VIa7P9RkXbdTv1niv+nhGSJkhinPfPz47+2eOD49rg
 VRL5d8fSm1KF74Og75A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX5610fp8pBuRe
 NQzCeF09X2stpfAvpJQDpmMaptrihlAliG0Tz1wzvBfgwUgcIDwH74XS5r7hzccElgT3PktYSTy
 0NQJQMEZXpSbDlS9yLDKtZxpvM6mbG0=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bf3c5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=MjB6iF4OtMoVdDMQ9_EA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:52, Jagadeesh Kona wrote:
> USB and PCIe GDSCs need to remain enabled across system suspend for
> certain use cases, such as USB host mode and PCIe non-D3cold. These
> GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
> their first enable even when consumers no longer require them.
> 
> These GDSCs have a HW mechanism to stay enabled during suspend while
> allowing the parent voltage rails to turn off, with HW handling the
> parent transition to active voltage rails. Use the existing GenPD
> hwmode interface to let consumers dynamically request this behavior
> only when required, and clear it once no longer needed, allowing the
> GDSC to be powered off when unused.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
