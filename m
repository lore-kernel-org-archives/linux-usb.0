Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994016;
	b=XCBKjfcHdsetlzndeI3R9Yexo8/h10yohEgd4duU830qMgObq3R+NA0gX8eOEVtM3sJ1
	 XCcrucQnLwhfYtLRkMLPBN5tX8X6gQugmQJ0XP8/Uhyja6P4juwFraSok5KArclWsQUlr
	 iOea/s8PTocM8Z5yNL8ftn97xVJQKfM3yJJzlHyLM+VpkJpgsyBa62SucorRTQx8I3WKb
	 jsqzUR7IWkVKuEABmrF0arSFUwqGf6mn2GON48RbSefAkCummkTrhArz4TsquaIfI+lla
	 anrHPrCmO+SvJs29flEbr+YwgokCyig3ADB6V3ln6JyG1M8IGYTYwJl/f26Y9EEewdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
	b=oVaPBqv8KpJtCnowYQgco+wE34INr+OO9+OhEtNe8szl6dxa4fMjAPRkoRGREfEwtxZK
	 v2T1cmEWpl1Ke32V2V3ND88QH0espjW2xQUpuFa/9dty93LFkedG7uRRyh22kOjzDN335
	 E043jwuxmKRPOjVE7zioqg09SOA9u1pJwpxGXDnEou1fWf/KJQqgnemnPZ/LyUdE5yWyS
	 zf3n/u/Is/Hxd/yW+gQ2DjyylO5D2HSqysE2wFfcF6ziivdUWgjU50q+AZ/I9Dd/X/2zH
	 D2KJCEcZq86EcNxS6wJod4p53cpmkckXdWYykcr2dw81sJ9vllUm+WopWEPw3Jum+6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TixmDXY8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxkyGmHB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38091606A32D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38091606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TixmDXY8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxkyGmHB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pYpV2956638
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:00:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yU1RuYheJ+2iWw4kvpHS/lls
	WvbpYQuUGQNLHSlqTDQ=; b=TixmDXY8a6u/Pm7xL/JMnYHWpztqTAyfl1mpkHXZ
	jCo3iBNYY5DNjY+k9qMPktw7sMxpGnx7sTQfRE7lnncr58fFkpbGP0ICQV1y9ZSN
	cwhRJa0DXmq1k+5e9j9a/fjG0KXzYUdngIKGYrIkIKrmRc+yF+37eIenXsXJw25O
	hXtRoZcsgHv6rMtyqQLaR0KZjSoFJ3yR6vyYlXR1N0HsTJRFSToB2Qw2bZGeB5ut
	E+11CCCvr3eehiuKPVM4PbPyAgx9vMOKOaKBNc/jaiLgz6Ex8pfGW00FeYv4+Zlj
	D5cVP2B/skZBOFf9pmHxHkrFWbgws963zKSrr5Ba6jqKPA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw31j3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 13:00:13 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e8d663d7aso33894261cf.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 05:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994013; x=1797598813; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
        b=hxkyGmHBUqDLL4a2mbAyvLt/KgcnHVK1Xz1HnzYIyf7b2ZbJBb8pTqZqCpo2rhPtpf
         WryLW2KYpJqYVc5frrnbKh42Q5Jfg2oJ1GyBElRrJCj0aLcESFyhaIn8EN9F5yyGLDGp
         7cvgZKYUHW9gSsxDpBKktIvxJkJyrp5ZLzglze6XKBWUPji0lFWmkHyxHB0lwniSh4iX
         RBwtsuQau7fYOuLbX3tGMQPV4WcGvxyuRir3TKBnhGupTmwdA8vmYrxsIiTGfQWooebn
         QrF72SvRyMbOffbRnfI38ZwfU5qu9z3jEWZsDYd/D/GVF8TEAky0FhZgpzmV/zf8RC57
         2Xxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994013; x=1797598813;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yU1RuYheJ+2iWw4kvpHS/llsWvbpYQuUGQNLHSlqTDQ=;
        b=hqXyrAJIrhH0jFy/GsSLymmSdTOLeHLwo8mMgCKhkvUJCBQ1fgK9zci5iuhVcTlZ5v
         jN/QLKbkQne+dtDzO7K9hLUA4HwEO5kxQtbD8usc7RgQc3o1NBVwO1yacSkHA2y5nq37
         Ini3rGH3wjqUyvfKcpxywgel2ZJ9jnJ2qY30QXNwQNpy+E0lF4uQxJQ9xhvW6mWFaqhf
         NB0evisklqrQ89mi05kcoHipFmk2n2DLGADio+8dMt9tp3fYuyaVcVU7PXhHGFUTuWtb
         xGh/NrB0BVMKA0pMJuXzxWXYz6p1oP4oordURVOHrW36gLUXxgQigPsyp2OgzH/fNcn0
         J8nQ==
X-Forwarded-Encrypted: i=1; AL+hErG80il0UeIswqBvjieJIUXeSq9N45bfeU3DmptENvk88DqwmrA/fNVE3auo89AFYRX6KAqq/IZXIQQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IAcKz9JHA0iCyV4DqpAKh4yeZKg7NNT+Xc2cXm/voAO1yqH7g
	c7WzF/yGVcCv8gpb1APUjiFijOuEuuN384J3VhfdJLqBfTTpOL6cPLQwI5SDYabcf6/72R2OrHH
	J+C2GcNWBxI3cxztwnaUJGhhh3zufmsK8c/M0An3RhZQjtOzKrT87KPDqHqjefNk=
X-Gm-Gg: AZFdTZck22nx6qOpRRHBk+g5MveOiPyTylrvZBpHCLnLgcaVLDHIjs3cdgEbBX87hOU
	fVt0tJlg+Sfs/30NlQAsCTllI4JsCywdBPUq1CzRCcB7blk8cj8aUcaNbIRztKYIzM/gvXSEX6Z
	rT4bEo8p05Wh6NQ58/hG19bCzq8NzwoK3/sbdlZsJjmx/7+gHuYC+pLpVVJ1/0Dv3urY/YxgKtW
	/vL6JheLETeRDRN0Hcu+F242j5ib/tuS4GN+ck/aVD5Ui6OS4fna1rnz19PmojJp/ViuUC8Zzcn
	MbKlu625KtMkQvLopYMVqXmT8ybVGhKyp9+cldaT6XeeSoIcJMy5p4gGVK7J2jDx6XfOCqpS01P
	gj8tIusDt8SZKuRy2sDbKNkKPjCADIeMQwggKJH8AcvrYKK5Ba90VNhrGxX+VdIon+OvevYnBkQ
	==
X-Received: by 2002:ac8:59c4:0:b0:55c:2c73:ba86 with SMTP id d75a77b69052e-55e990b281cmr41363351cf.28.1796994013007;
        Fri, 11 Dec 2026 05:00:13 -0800 (PST)
X-Received: by 2002:ac8:59c4:0:b0:55c:2c73:ba86 with SMTP id d75a77b69052e-55e990b281cmr41362131cf.28.1796994012165;
        Fri, 11 Dec 2026 05:00:12 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm50479195e9.2.2026.12.11.05.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:11 -0800 (PST)
Date: Fri, 11 Dec 2026 15:00:09 +0200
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
        linux-pci@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Subject: Re: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
Message-ID: <tqi2xv2udhnlmbxzi47ioruaj4rxb47ztdo5a27qnoghxr2yij@2j5vomokcz7z>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX8T5Pi4cNLBme
 fTVFu+IqmFU1k9c/skZ6Vimii7YlrTvMRD6w11oRp4gG02WPn+dHIHKEVrBIMe1rJk5zKLTYanU
 C56i7piE/8fkCidWliuA46RHdMKJGS+u/cVRQrwWptWnAYP5UEST1SrOPsA6mTnRyaUgwxhmKGG
 uJ5Xg32PKpaeK643kCneUjIYZmg6WLtod60IcHILcrodLHghZ/KMhFGCiUtMme+Cq9qjTuDMGR0
 LuWY/mcIWtgZRcniYXdPbIRQltJwPGjVVRxflkF91uBKF/VYtHRThYDgj4KyIAKOt2U9NC4EvJW
 EUxsp8SeSfWa1iqTelzT7WKCDlxjH60WQ2NoukdEmSMxt10KyRwlaQOZRSAIxwzOVR2yitzYi6i
 JNQ9tbA4a0J2hhw6QFpGCRE/spkTUQB7sAkJbKy47PODk7LCJcIrVYxyEFzhrcnhxw9/D496MlY
 Lqt05tIYVsReGBI0kpw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bf3dd cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=dEph2ci-mBKv4lsaEXkA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: H7U3vVX0sTXe_xXuvN9h0yGu0TNJ4EUD
X-Proofpoint-GUID: H7U3vVX0sTXe_xXuvN9h0yGu0TNJ4EUD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX9ZF/W8AQc6VR
 LrEvqTv8j2TRkueP3uOLVRsA6FNokyY8l+4gN465UWrLjszjQDmH711IQ5fD8uz2dtiVOXIZ8Hn
 BRt03gj0ycxSPLAGQmaKLntkNno7GRc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:56, Jagadeesh Kona wrote:
> From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
> allow the USB consumer drivers to keep the GDSC ON based on the
> requirement in USB host mode.
> 
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
