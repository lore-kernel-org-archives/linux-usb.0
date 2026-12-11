Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994037;
	b=gCyNXJFsRtBDgTwIjmZJ+TFLG36+dTC3K3t+Ar9i3ahH53NTjbPxxQv4M3AivNUHXfNQ
	 W3uQvtgYCllQORTuzsbSlZkoDtpWjPI0dD4dGWLClHZt8f9XHi66h8DT/PfrO5X2p0Xu2
	 x3+aQRDG8WPSyfRv6FKigQw5YfMN+r3vjLLodlukx0kvYzN+8UQEKD2C5hU/u+XeQp9pn
	 Jy6oZsLcUWK75ign1aTzZPD2m0GdM9lQX+UoiFdng+/LZ/fJ2pz5PpLf0lNcFRRzLxzrO
	 gsBCxPFzRTYHOXuJSx+bWJwC9/fWUd+ck2UhQyj8P2UthXNHvBerGJAZtB4Z0JdadKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994037;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
	b=l3VGkhgMu0rCFJjIwDYEkGkj88aaVuSa3WGjLYRsA6TKEcczMvOvntMTjlDjStOF1gA0
	 9T0TuUu8y2BwAz6sKBCCvmkGuGE8NXTCzTaavSbUjFKzdqwwPBbRtidILDb1q8LhGjsZ2
	 Veg4PWnJKnbjMt2EjPU7AZydo/nDBC4XBrKD/dC8BnM3nKR7WZ7DS7Nb2UY5wLmtKiIXy
	 grngmVRG0vEgjnBoXYZ7KNJfQypgHYvN3WdpFtgf3e5Z7q6J1Gh+qK3TCjLSwgUJLlsYb
	 gCsPGErfYM8QtNavPv/1Hq7FZQVkUkJiy9s4/2u6KKvvVFZDnNN6U4TzDmiGVCYvtEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pKKjv3Oe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j3WL0HG8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4853606A329
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4853606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pKKjv3Oe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j3WL0HG8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pov2904612
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:00:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3cKX3qgX2wdbQ4cDdxnSuVYD
	VpiChItdKyzlo2t77So=; b=pKKjv3OeyAULB3v2J2d5TAWhbexnhpgAzwI9/qE3
	06aWWt0Jwr7eUsax0Er+ftXexlkYxt+gW9ollu+G1l4C3TtbYOrsiidmflcGCuWf
	Zxmdmvf3WuzZbQ3c98vdPBQErVUUVgxlskR5x0LvoNBaixwfqiyWes3+3nhWlG3d
	9KgMJAw8zC5IPLoJgZdwSt0BLXSH6UaCB26uC4NC23PxwCfS6a+c3w7a1uZLWjcg
	Vps3uhTsZI/xS4SJAoergx2pNX6GsCi4xZGeGD1qVD0zdBDubTfh4QDQfx+jYCAa
	3onqOa/W7BFsbIBFJKbV3jRIYYQtR00qsmTckfs8JuwCnQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpafdb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:00:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d62b80650so26761951cf.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 05:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994035; x=1797598835; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
        b=j3WL0HG81xYXR1VdYvNDM028lmspUbqHAwhC5jkx0z6vB9zPrC4+WpzJNa72omA3v+
         xy5hjBEQ3zm5QuaNRfTz0fxr8mX31khAFFJsu3UFAnGQpJ4f3Efqe/xhhtanXPmxJzgY
         ZBeMZcjWJ1rBRsm1mkAUPzBXUvrPXSFpTLiCv4iSGfbjzdNeUjyDuNvIPFPRLl2PN+Gp
         QIOrOoqSwrz6vDIVAlQXBmVtZ197vVH+8Ky7FuXwy5ZPFCfriMLqF43Urza8UAM8GiFT
         fqab1rCWRLVQirhHQuDtqycOXKFIbiA6M/QJV0SmP1mnqTlHSiUZCtOFB9p9ggz0kZpE
         wKog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994035; x=1797598835;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cKX3qgX2wdbQ4cDdxnSuVYDVpiChItdKyzlo2t77So=;
        b=rcivzrfVgeZzE71MRSIID22jgCiSENLC9FJPDvLGmxQhbBkK8AP0dr02QxtTeOqLte
         dxTm9KRZBppxV6SBgFrAXBDw1Qe3KOSGUX9iAXd0WfGdlY3c4qe1oX6epDwptXp5kTx/
         6BsbYZjWZEZTeWJ0gvtUzZ3tUJxbcOrhfVEgwzZTLIYAS0DpapYk7Pw/KN4fEnjoHcGL
         VYvdIIVcVh1ESdGw1/qroVw+QKPMU35iSjTYWv96dpyFBxWt4SM96d4tZDS3itx3nfpx
         akG6cqPs0/Y9tCKG0IxFHkcNkbyR+JyOfvf/cs0BFxptLCRI27O6wqkTPetLLsx8zPCa
         QGyA==
X-Forwarded-Encrypted: i=1; AL+hErFuJDEqiz3WajWUASQQE/UuKUAR1f2vgbgm8qzOPEL8RPnGd9X7tSzVjxGu5rlqMtxfQCHzuMrlzWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z99gkbdHnhFqtJ0i2yR0YEVJfj3qkxGHZZGJL5j2XxlnVGVEWII
	EMz1j7IoZGb6m7AC2UXjKXHm8afRBRbRJwgI8cRU90Tix1YRoPEvjjJCecscxjt5hg3CZcNqLFP
	xFsGNPhf3nUuCsPsU6CyIP9IXAieqRkI53lCjYXKThgKqtPL4OuwqgN1WFkkKHwQ=
X-Gm-Gg: AZFdTZdt4yxak7slDyw9aESS27owYtcJKpfEc2JuSSgWde5JI4sKQZNCxPNaQbGV++v
	L45NdMzBWkBctMunfY87n+pCuHsGggs6jyQbd+/aIPKsbmp9ZR95YlbKJgXODZlp+qYqePrLKgW
	X+db8n/w42HfbJ9yuQkLDFEJB6Ukr2Ynh99qkFXTtAoN31tVkLi6cV+m8tyEwWnoPCnVNO2pPfY
	NizEMQvp075TTuMVlZZmz3W4+VdzSQLmid9i0AVBYdXYd+U8U9FRlglWuk+rSTKurytzY3BU59A
	8GI6RCKjFharoQT5No+MHTzBawDpvAJd/fGSGgFi5kTaQinVcvceB8KD1gJR5Taj+VpQmgU3ucq
	ampaJLuJlUz1bDWmWx9sWHelOm9TRxxjaGp4e45pu2v/tlEFrjaFTAKvJwKNnUgeupwY89NCkSA
	==
X-Received: by 2002:a05:622a:a586:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e98fa9878mr42751191cf.10.1796994034396;
        Fri, 11 Dec 2026 05:00:34 -0800 (PST)
X-Received: by 2002:a05:622a:a586:b0:55d:bcec:fd23 with SMTP id d75a77b69052e-55e98fa9878mr42749801cf.10.1796994033540;
        Fri, 11 Dec 2026 05:00:33 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm4815690f8f.8.2026.12.11.05.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:32 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:30 +0200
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
Subject: Re: [PATCH v2 3/9] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <xbkrnl532p7nv6gjzfberxf24ckbhtad47nwglq6f4yhku7ci5@tff6e3aydin2>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXxQISGD++CU92
 Us7sW3T9+BLC6ZwYP08i+9COOvIEUJohBX4JN34XVSAvBoBMtxCvVBZN+T8+XfVIH8gpV5ELBEM
 E6spjuC2fod9cjk/09/qKP1JtKBeAzg=
X-Proofpoint-GUID: KNf6vu7hXP4ju2mb4CpY8aERupgcBOcN
X-Proofpoint-ORIG-GUID: KNf6vu7hXP4ju2mb4CpY8aERupgcBOcN
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bf3f3 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX5u6SKGGGnsbi
 U7A5DHXxpvpStHaCGDRoprVy0iRRTmKTWDs+eklZjV/QB3kmy7k9ZbIh6LYagvTMpNUXDHjFmN8
 OigOOUhcje0BKhvoBuGcxWpY6qWeToR60mXxgA4i7O11sVoUcaolJgI+nh2/L1lTc1RzseWuGrG
 HgUghKtvVbB5gjtzxadHZ0cwVwLehP5jotNnP2EWoh0iGR/qfRX8OYK9At3sKHJl33iCLRRoB2S
 nwfEau3DsYboYyyVlYK+AmIEcMqycQSg7O7V9QHA7tCPJTyg8iDHuzam5V5MCXYV3thQLUqjwOO
 wU5UeJeXQ79xuKup/+qbkjegeQJc5c4X3sBnxugBiaKgRQTv2VM826A4ruPz5uNC7VP+sxLP5LN
 X8VWS8CYcd6cigS/Jj7XYwx/OfQ8RZgKBmRYS/eGgMRxuk+Zo+bLg4WKIrLASZPWSwVljfcoIAZ
 vgSXytXrgT7UuODXgww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:54, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
