Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359949;
	b=rY+t1kC21wEcTj5FMVGqvfZCO65pDcFZ/Y5cQLNGbOkyURME/dFdu+lrvO8dyV0yKT0P
	 8v2L7ZeFhgTFq8VdrdIYyX9FxbhCiZRH/afIOr4LLiVVr/dXzh0zMtw/4Ue+b/fb1hgEt
	 0VsLUGLedzkAtUktFZE+4g/D4NN+nipiCVevnUK9PLE62Crbab/goVkgMxxOweWcV/FwH
	 gjDJuAKQ0YzhypoZZipvFzYWP71mNLAIVS2CEaerCgO0az6tw5ILchg0mklOJ8Mz58dQN
	 9wLNSQYhxR17p2Hlj2ZxysBYJS5KcoKtrC6lxE0UIKLvrNBnSNwx/bVumXuSBgasJhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
	b=5kV+Ki5PWaJmrxy2YaG7rVcs8DB/jzE8X63E37MNsF/9C4uVWI7BUYuSnb+L/m5o6Vrd
	 uU9DPCTy9YzIscW+gnNAHKYShxIS1QcNvzTiuZ/yZ60RyqPq7igkunSG0wSWJd34RiSUx
	 ubLtLkTrxQ5UgkHeIt5fsDstYl7JVZ8TLvl4PF56CRzY6KDod2GrM4cSGFypqC/leedc2
	 aPHr0lZgtyJOPijBms3OWKWSYA3rgA9BTvs6d8JSMaLZTqbX0WzxtaflfzsMQJrmBK20E
	 1OfNMnDdIXc6ZRGZcAFU2wnVULi9eYUyWWCC60J684/44Qpgyd/Q0i9yHWZJX9CDCQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQtkmr5S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irvdDafK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C7E606A324
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C7E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQtkmr5S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irvdDafK
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxdZ23730662
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:39:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=anFSG4edEgGjRlgVuXYWYbCh
	KeeOpfnH/ZSOZibO12s=; b=UQtkmr5S4/fZ2RzoK5KJWz887FpC5E86h1LonzgL
	JGMq4TT9rtJhAd8sQcG78XS/hlrrZKFBxjC8wy7/khHyWycCQ15YBo/W+4Q8WoYo
	Istx5GSrEGKo+bXoHR8Q//N4LIMwopq8275eECzezMwqk1/0KyfFD3+/+ABm1J4L
	T/FOrsh/e9KB2H3wmn3S/QLtR93L4IdgsXTToXe8Cjo9rjISNcJ0GE/ww4YoxKh1
	z9IET5iXvQX8lbOEsvq8sfe6sYfSyeTBJHqZhB+x3Mso7RN/X6hF+7M3J9KjXkRL
	VU7fDKq1UYfpGUGjGd0HXq85mK9dBGl9ItXun0MGPNM+CA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2vtx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:39:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e66b88b31so15961351cf.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359947; x=1797964747; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
        b=irvdDafKk1xrQXm7JiNvwOX9KDNEkNr/heWmCJor1Xnm9EMk2ONqusIFQBZRDjUsjI
         +osTVcfkfkZHkK9ksakrcgbghiqqjXo8azhubqfBLva3C8PI1X9VLAchReuAiDW7mZ4E
         TGeCZrpeyvjN5N6vYAB4E1YQeC8fdCjTGBIJ7cIIg+deSxwjbUip9SgGGXI4r22d5KW6
         zvrSo9aDXOPjYeW9fBAz2wSYDPySGGEUYpn17YcD6LyhwR3lCxinDpDud6kOl6jpbljd
         CoQLcy7zHHgB1x6TY4knaqGecKu/5pHEuvwGztHpaRTjykw9y5gi1WnYNPh3+FrmA86B
         dKVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359947; x=1797964747;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
        b=sWvMF1S1jj4mwK0XhC17403Kj2WYGz6TBrNpbwy+8YDHguLvAwPmu4ZHdkzG4J5eNy
         XSQVkLKnZHtp/mY4TtIjfbVvYe96nEBAtF1JmGDIP1MxISUg9a8tjy3XzXphKc8RWwn7
         9A8kS/33KirDaz+s7Knu9H0bQN+O0BPZNplqy0HmdUhMMYF8OTshulQrT2ZQytXO3DSo
         RqW70ZdYZiDgRnbjbEGBAjAKfHG659kYlkAR4r3d9rTc0UBDWBxOTCYyMEWRb2inHNPB
         tj8kmfxA3yzW339+44/WJv7mkeZ/mkMpine9l74I6Q8/qI1hhaNjIHO9toc4moo05B3U
         TdNQ==
X-Forwarded-Encrypted: i=1; AL+hErEOWdrX6D6paH7hRo8eCyXbow2uM0kIuKPtzQk+SDU2wQ0W4/U7+VgJ0McmO8YDvyNYWMYSt0Ax4xs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM9uCg4C+KimV88VSUbiK9pd/Yng+0qiyZ4S375rkKM5dG41of
	Dhg2HMIM7F1TXpA5b/cCsK/NhyZ9q+R6BSxlg1c6UYSQ45YZJqXCsjpCGdDwS11LwgPnkBvmlJD
	kHzcM15oEWmjT4D215OU0v2kKcVKWjGIXcX+P7Ay7d66BCYRjjsm33gdp7lzGgPI=
X-Gm-Gg: AZFdTZcqu72nyV6mdxJt+7CHrlqRuy3rGd2G9fbUVkVorfZZjId8qm/xb8eN+hQVXiY
	0NMpV7y43kLYMNT0DrQo666Z7+5wUBrWbc02w0wYuYVCyRQhj0OKhocA1g13Lo8YVdXnxpHRcZr
	jxhdAZyqKwhildBTWs8STmXJT6jQBqn9G2w3FKkruCmI9L5cRhY11uD9fn1grH9igWFoav0mXQm
	XQfJ50sp8kzYhTVRVnxtwURG/2Kl+8U93sJlNZy0/M0TcbnG7OxkowQKJiI0wjjWbQ4eJkdQwrC
	g2f37ndg4UDiaLPNjqVbrz610S4K07Jyg2gIGIL4O6bl5FFwNmv4AJSNjoKMVRDy4KDSWcdCe5t
	BrrOIB/9IQOnoIiJNxl+pdDMME3ltadxL/cz7HPNPnpU45HdWerDhMjw7TwBCNITGTwBHdDyCsp
	MBw0ZQXvRVsPs3DrIObNY2cyBJCNWD5OmZYwl7M3MczYx5UyS4bRL7dwPNWlrFSK7FZQHsMcpo
X-Received: by 2002:a05:622a:354:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5603dd1f711mr4620821cf.75.1797359946998;
        Tue, 15 Dec 2026 10:39:06 -0800 (PST)
X-Received: by 2002:a05:622a:354:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5603dd1f711mr4620351cf.75.1797359946459;
        Tue, 15 Dec 2026 10:39:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043563csm661144e87.68.2026.12.15.10.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:39:05 -0800 (PST)
Date: Tue, 15 Dec 2026 20:39:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Peter Chen <peter.chen@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 07/10] usb: chipidea: msm: do not force the TX FIFO idle
 on HSIC instances
Message-ID: <srrfg64njsblgoypnicf4pfnwghn43jtaklq3memmkf6z3neus@3ffe4r5nxerv>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-7-e5f93ea76ffa@oss.qualcomm.com>
 <aoVRtt186dVs1sG1@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <aoVRtt186dVs1sG1@hu-petche-lv.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX4eapH4ZdVnFl
 uHe49VTXbh1mY7NB0qgN5OyS0vP+AsO+1lAxmC9WPkLcFRF5goQMkHPm5Xi19LlB+OovnsQvWpl
 p5KSTkHkEQoC6by/RtW+yckGNg0+yKw=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21894c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=htviPIt9NxjZSnaBflIA:9 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: Czme8AiO-Zey3biQDCdckZIoq8tN0VXw
X-Proofpoint-GUID: Czme8AiO-Zey3biQDCdckZIoq8tN0VXw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX/fTek6qRmYNJ
 10dSmrT5HIoADqUKq0u8omQuw+gY57apkD9p8C81objKw/GOcN4HRzEV2c7hskI12mh313BrXZL
 Lvpahn/BnWfgRcdJWl4s+flrCIS2A4DftDn0KfHnfr/whfkCpiXhX92GItG77DzWW/qS3iAifMt
 JBEFY53MULwSsadTY/NqmffXQ3Tpld8bhQfgLdp014tjgC6OfJqfvZl6sfVYjG4fo9L5F2wsB1O
 JZOd8dl9GCWQvSKwcc/468Zz8FVVm/o8YXu5JDIjIeaH8OizBLSQ7OhRpa9abb36s/7iGTNH5av
 YzYHxNkc/Ty+Ju8BethTUTD7y/7sSxyG3DcIeIqzq60SFcEYcLtl6x35xAqg637DpDJB41SmrAs
 Kw4fksp0yILXJBMzQq/TtO9+9HFRp3a1NylT0h7nDfQ6hcmBgKSOuNT43n84a2NvlsU3OmaXwJF
 iEZkC5oE/kMRXz5pzRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:48:22PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:11, Dmitry Baryshkov wrote:
> > The controller reset handler unconditionally clears
> > GENCONFIG[TXFIFO_IDLE_FORCE_DIS] as a workaround for an RX buffer
> > collision issue. The vendor HSIC host driver never applies this
> 
> Why you said "vendor", it is just CI MSM glue driver.

I meant msm-3.4 kernel tree.

> 
> > workaround on the HSIC instances and leaves the bit at its power-on
> > default (set), so clearing it makes the HSIC instance diverge from the
> > known-working configuration.
> > 
> > Skip the workaround for HSIC instances, like the neighbouring
> > GENCONFIG_2 write already does.
> > 
> > Fixes: 47654a162081 ("usb: chipidea: msm: Restore wrapper settings after reset")
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/usb/chipidea/ci_hdrc_msm.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
> > index 9a9410a814e5..69be194f8e27 100644
> > --- a/drivers/usb/chipidea/ci_hdrc_msm.c
> > +++ b/drivers/usb/chipidea/ci_hdrc_msm.c
> > @@ -108,8 +108,9 @@ static int ci_hdrc_msm_notify_event(struct ci_hdrc *ci, unsigned event)
> >  		hw_write_id_reg(ci, HS_PHY_AHB_MODE, 0xffffffff, 0x8);
> >  
> >  		/* workaround for rx buffer collision issue */
> > -		hw_write_id_reg(ci, HS_PHY_GENCONFIG,
> > -				HS_PHY_TXFIFO_IDLE_FORCE_DIS, 0);
> > +		if (!msm_ci->hsic)
> > +			hw_write_id_reg(ci, HS_PHY_GENCONFIG,
> > +					HS_PHY_TXFIFO_IDLE_FORCE_DIS, 0);
> 
> So, it should be a standalone bug fix?

I'm dropping this for v2.


-- 
With best wishes
Dmitry
