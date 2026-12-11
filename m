Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994066;
	b=Upk2uSdlvvESaIEml6R+xjY6tRB48wwLj6ZjJdhhKKJrzfisUrd+eqI/3NM92YPJ+cDZ
	 PBpfXz8eM4KXsfcOO7gE1a0uR1xdaEE6dfS/niYbU10lVeOrs6Gj9myDhagKzxcIF9SjE
	 rdSj666LwHFHF9qFbojLoFIE91cKgCtR4cebQVX0XsbwO/GfE16Eud+XRhZECDrYMudQs
	 to35i/RyyCAkywToUwhS+5X5IqlXzQ0++GXnsfKme/ADic50sLYWOUXZR2CqMrFusWE7N
	 L+WKmYDNHV8HqANgwBRhcMp8b96PvWT6xubiwwgNmn5D4ajEfO3RkLCqE7pM2SrVSlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
	b=3ZTjSt+phLFO+Lur5HrmBwkjOiadWf4VPkfq419pk02gmjOS3+7PYCYAtWOqCe4Wz3ZH
	 ykfpRPPYfYGnOZeZuMYuVcUya7sPuvM4GFtBk7loagIoQXiv5qnhzNpE6EsUkkeoxLqYF
	 O3sHN7xk2O5eZHVyCaiUX8RgSgf2x+SqgrNzhYJmsRqQ6RX3jX9agGF773GOU1V7BwOXW
	 BJaGcltGg0/ZcFUEWSgggY0osAf8bWPK1KIbNuJvGKuo7vbIZJaOjBf+dwEy1NzaK7A8L
	 p8KZtoUcmD0TKsF7R/CBlwPKA0LrmT1lwUH+3KZLyst9CeLxtsXeWkN4O3JH1G8Pebg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JiMVA3ub;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yeh45ORi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381EB606A327
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 381EB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JiMVA3ub;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yeh45ORi
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4td1473630
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=E76nSlUkZYoK3Ur2VqxRaVj7
	e3ZVa6mmyii7fBajMGM=; b=JiMVA3ubqTf9TxcOzFcZoFTtDsAtsndfvODYTXoo
	jRHLvUHRTHQEHenEGdKGjnRYeuPWD696ruVv3RKrz/9OMKorbp0N7vgqzFGKuyfB
	7IcvVA0Ib/ZUDPzETt6wFWMHLhjS385nWXHnLVByyjLszSjQhGR8YqFmcyWNBIhC
	0ht+58VwJUM/9riTUdNFoxVdfrAC2/MhKWXrsIaWRMAL87iXD39Oi+YPKqzg/0Ad
	U3q5aa5BslQrgOnfo4FdLxRv0ULYV/wWa5TJ648ka7e3hm33esM3mB9orl3e8r8D
	3VgO13QB1RmDNtKAFszIt45ffOZWR9iFZkfv4n1V3823pw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1awg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:01:04 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dbf67a45dso10314311cf.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 05:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994063; x=1797598863; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
        b=Yeh45ORioS8hcdSf0TL1pKkYOPrN6gspLa3/+yq2Txz/uk72UmvrsB9S/OProf14h7
         ZwH8RMnvjCZqgYP7S8OTq5yrXRiO91v1IX+gXugyhzcQOURMr1fhB1wRxclBS9osW//b
         lwOytJNqtJEGoaJSiAxXyC09rRI3OGCHFqcl70tCmfw5VyRnvoegCAQFcVJvGf+wHe7O
         vQVVyQu8Y2F+IaP6IENN1c4tIohLVxdkg0ba4Q6MWQXhrDhOaRrtFQToTUyjK6iWkT+5
         n6uh4nq5rTgJg/jtUy72USEvra/nlTOyc6nxOMUx3hbHgcKUp+E0Zn5a+UlEAPUwHCRd
         /Ymw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994063; x=1797598863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
        b=mzM1rlo1ir4jZaGemMx/AltQ+DtKSfa9OTNRonYHL6S4W5YHZDFm0goX30CXYVj74C
         vRWIJWo7BE0UoFovsRSvFS7BvT1hmDk4Fq0vzU86yPvWqhcb3y6F0u7QdByP4pnYg9ac
         5HrdNbBNM0ssrZ6wI18/OhRVZHksD7xv2n64NleeS33x1z6Rt6FnPnF98nFSYjP8fsbh
         P+OW1CGeokbMdYtR98QLVhDsIXd6VTbZSnzKr3Moxeb/Dr4aOmCeUx/SpjY1C5Nia4OC
         GcrnYZG74RXck7X0EseGuV4LGvHrSfeH/uvSM6PBTQ5tCetP+CmUlYivdFy2PnCYIOGm
         vexw==
X-Forwarded-Encrypted: i=1; AL+hErFmTzSY6DTzsAeqxF1eSAO/C58X2Ps/LhZQaqYaWXvhjd4TSS/++ovwdMtDUc/RFjc06OD3vMgoOLY=@vger.kernel.org
X-Gm-Message-State: APuU4Z87XHGGoNQ03cu2ALJLhozNxB8F7k9RiXBFly00Ii+MLeZFGTih
	eVLvXXqqsopWKNBFJ2Daq0piHbsya2dp0dmEHxcTqK9qeJB86FDPj2gop+buqh/D5Fbb4QI3Cxc
	2FC69SM+mxA3C8LmykLevGqeI9Ln5JlLa2Gz4L5CIX6EzXpclEwaFjX6tMHSYrSIMxn9zcPw=
X-Gm-Gg: AZFdTZeaWC+sSQ7CVznLFl3+3fLQdRt5Om8C4t92GWdblVWir7yn5RtpB3XHI8ROLss
	l/QYy0+DY0KmVndjADp3emsGZSXz4pwIEBozd6kQ3JfQ0UCp+90ke4xQLNyRWg3jduG1TfBu0s+
	yAq6tfjxPqaZipPvLzTul/60NtKJFRX9ca1UlzmD9SgEENCuPLvKVQ+aULvnUr+7CGBcxqilG/E
	pRnxqKXQ1XybJO6Z0WK5JeKxHkK/mpmtnOjluLAYbMIl3iJRgtxcFiH7aqdGPG4hcJFJlpjUlUj
	8OEQLTKqKH2DaPfcg3memjGoQPVpINT5Lm0nQe26EShfib3E9pnCF/C0XIwVSvp8jn2WEl/1dGU
	/OcsNGgX7GlHkFv1vr7qTYrbObpRRFPVGlraRbsF+9x5RoHG3s0ZzjxMxqTR/8MIOEmjV6Z8vzg
	==
X-Received: by 2002:a05:622a:40e:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e990b4007mr45670721cf.17.1796994063204;
        Fri, 11 Dec 2026 05:01:03 -0800 (PST)
X-Received: by 2002:a05:622a:40e:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e990b4007mr45669671cf.17.1796994062486;
        Fri, 11 Dec 2026 05:01:02 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm54001105e9.1.2026.12.11.05.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:01:01 -0800 (PST)
Date: Fri, 11 Dec 2026 15:01:00 +0200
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
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <wnpdr4ciefgwrf4dgfv6wsvyfes7ebksrdjx37u7fdk4phum7c@hw7ync7c57i3>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX5D0DZjPRiRal
 Rp7T2VczskbpyVuN1/ZXzosQlH/V/NWXg/0iFYTKX52PJHpvGg+iyGv91DXa+TPWUpKrgTAKIdZ
 x0Jm20QZVwyxqe2qkitcCzpVki9MWrI=
X-Proofpoint-ORIG-GUID: xLtFAFtmEN-Q050QG1Mv9F53gtLaV2kx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX2ahzjw/xhagB
 AZ+mBm+3ZxN+MtafTKbJWswZYO+VJU8Am8fnDMdjIZ2sQzx7fkAmh/UaLKnlUDstNMFXl+epD/v
 QMqAKffWPVAkyIGQyAHbSPxll6Qd7OEfEC0XXhkYrfudf3vB7Sszt1JtmPAm2pmNEIrMHEi5RAJ
 SCKuzK/eUJoiAox2K7qjspwZt2Lr0ijYuCMzFYmYvTGX55bTVfOIZdZrZNKy0CCrK/mMt0Ttayp
 11NcQlfErZmulwILoe1uU/uWiovdlVV52tgRwUKX5rUcSMri8n0MP5tHJ0Zai6Py08bNkqRM8zv
 9BEXwnz0mFJiFx/w3xbcGLT8JHl2K6IcZPr1FP4xOH3MvuU90MV+uN68uX5aYpZoXDQttMBMVR0
 DRe9ksE1MaFkgSFuIS9yRSRSSMDVhNyjVA1YhbN9pqkBCPp9yPktP5E5dJkwjaUiDKmpvrNZzDn
 ff2gMhcKt+QgE7rvpEA==
X-Proofpoint-GUID: xLtFAFtmEN-Q050QG1Mv9F53gtLaV2kx
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bf410 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:53, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
