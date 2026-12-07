Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614714;
	b=jJEHMoW8yFCoFn4qCZC+ufQn+uJ5uRFmIGubI6NaioGpYScB51+KEBWVh3WDqcb8L4jx
	 0mWa6+YiKOI08dKePR/TSMopXP3BU9mt0XXm0a+inmnmK/TbNWQMn3KG++zb8JINfBDfN
	 h3OGn+YtDUnI68/LSqD1tGhLFyFQeoDaViFm8E1BalvX33Fp0svaraj0oRW1RWtZ/X9s2
	 XRp9dFH5LPPZ1m8S1598u0QTI7QUbfEruxVcqKDhU8/enR453mBiSrI4LIhSSF2CQX3ms
	 ytUTaILj6EVgNgkNtMQnYoUFmdRlKw4YPIhWmjZqn3SaGzzegB8Vft5dUIWsWNP/iLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8/8KMjOgWQQn0eh3Tl71qs5KVhZHLAGoFDPHdiy9+EI=;
	b=foSYPo/f4I5LM0MMxpWo0K4P/Dg2gzUqINB/eZ2I7FJLtVcdPtR7ca2C8XyajZEnNupW
	 ZjL5L8YJcp+kZJVzcQORrP8/8l3q0aNWrXEyvAOef1ojHcckxsJOPPxD81pxe2COJeIwE
	 4G77AzPeacAhGgbHsatm11zfISEPVJGxw/q+6aPz4Z28V9vk130qDSe1+uWDNY+P1j4iE
	 USYfHKFnc2i830COUzuqm6ugcjPfZKsR+JmAEkR6mhHCBY/+47De87UJe/pAKfQg5BGqR
	 VifeymKNmrqQ0lAliRBBzJTy+abvbLIIqVRl9j/XJGpUdUbq6WL39KBRIcQw7W9L3zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiTtlwuo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqy5oNSo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBAA606A324
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 03:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABBAA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiTtlwuo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqy5oNSo
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73Qftv1931886
	for <linux-usb@vger.kernel.org>; Mon, 7 Dec 2026 03:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8/8KMjOgWQQn0eh3Tl71qs5K
	VhZHLAGoFDPHdiy9+EI=; b=ZiTtlwuoyqBdZLC4OMwvWwoi3ZePHzPtI+kMe51G
	O9MdK5YenA6EISbbMuRJ6M0jiasQFbglGwLey1cQ4W79fMpnCN82n4ULX0QDq8Gf
	BbZCpcfSVMEKH9EJTTjMPXNDDBkxMvKMDpJEcYy4Djeh4yVV7Z0qao4Hvdac2NSi
	6ma9+fHSYVpVypU0ucKuw4Yjidu6kEjL5CpCxUAuE32CkQ79kEgmzEX4zVvwRI/z
	GZ2FluuXXrQbZhrR+u0eCusduiT6nuVcS3EUT6Wb/YiqSfC67+DqqGvNl3OiXJws
	lluT29xtWLISN/1YR21bM2J5C+uznSg9QRlFviPkTN0Bfw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj59ny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 03:38:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so8511624eec.1
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 19:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796614711; x=1797219511; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8/8KMjOgWQQn0eh3Tl71qs5KVhZHLAGoFDPHdiy9+EI=;
        b=cqy5oNSoS6Fprz+CIqq1vfTBYg+KD+IJrt0F9h5ANS4RBhUBATTVfB1oW4dYjuL17L
         VVn15juJTOt1pH4Wj33hrbJ/elJdSd/7Qu2gYcAkQ0AJo4TDXItXVIe6OKoCcq6gFxBg
         ROidBUl6Yrhxn/2oqyDNhl9Oo5fdYzYLif+Yh2oAylI4mt/Hlg82PtotzluPsD6tG6bG
         7iYGQ/FipXRCG8pBXmrh5ISBHxxRSpUdKcJS00BVmYA6dcu4IC/FNs1NIieggca7p6Ks
         11tLbBGlNFvH3SAfU5WDDLBQVC8pG/Ji9VFIfjGsKGiDmvTCwrQqzsEsIv+t3MOg4xiX
         uCBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614711; x=1797219511;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8/8KMjOgWQQn0eh3Tl71qs5KVhZHLAGoFDPHdiy9+EI=;
        b=NDt/IqUFU3otkQ2TCug0Bg5EqH4v34g3HA3IjSyVdvk/vzmYthw/Lv27SOuSN6gQ4Q
         hLWo3AYkWeSMuhsy+1IgKvpX14pWYUIlmzrQPCsT6rVU6Wow3ZMOYx/YiBBwXDRL5aee
         997gPHBweXHrCMOX+6j4rck4tB4sy4VDEWCxPQIAbpmFwd96kpZNzV5OWAdE3t0A4mxz
         OMGJj3cR9/ZhkisCsuHgeMzyqXTWEN4lz5UdxklRRgCmx0mTZJAzOBsDTM8LCky9bjxd
         1TiqpzMR+3FNLoI6mNxrfkdBtOiK7StzlPuh80y45/EuXm8GeYAgpBFEetyBqldxEEhp
         KaoQ==
X-Forwarded-Encrypted: i=1; AL+hErFmG0B7pLgCTwLH9QH4iCrICWTktH3B1KDaoCr6mCeGisMdR8lN90sIowDQ6GQhgaVAvUSpY7DJ9m4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHagqFhqbb2lOUjbDGMLdOzbg2/wIcSoYbVeu8/IA/hxCLFU5X3
	GD7chwGUxHMwnIzy/q2Nu+p5yzsKDdWUheouW3pQwUgYBbM18odRH7mI3CTjPSKN4b8KBDUfnel
	74TnJelKLa6YBvhqZoY6fI/o0FEPCq7SdYptyXAHBOrddw+M+UjgvfOehcoJVMeM=
X-Gm-Gg: AZFdTZer39WxMRL6Z9/L6vvLcFX8zVOBjc3OkDDTnjKGfV+6f83MzuGVFwWRSVxFhbh
	FcioNWxS1sKMljJXzWFz69PuDujH0QnA5GOY7fuv0RlBjzLdZELX73i/0zYpt286gCH3VcpTA4q
	t/5MWvnA1XhA+3a4cTANZCPijT1iJ1l6IlFwxgq+mZHOUADWogaeAiZ3mmgnOlBF9a72OTZl0O7
	bCcZphzretnD6B+Gii6b8dVFlJFq0pWQjemcqVhKqXwIowG0RAgENtzeC4qPjF2k3g+lB1KElMs
	jfnOJsLOmIxTEQ6loTulLmZKNYj+w2p6Klm88DP3L32wBAeesan/aJkcN7fQoRI4YQJ1VWV5AtA
	GM0DYJe7XXBbgA4MFg60aQeQL7HLp5Ck7KNnHjIbWMkoaxiU54Rnqo/wv7SpoxiokJOeRLZrcLV
	BfP29g6T05MdVCy8sDcArkaA==
X-Received: by 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr9399480eec.5.1796614711290;
        Sun, 06 Dec 2026 19:38:31 -0800 (PST)
X-Received: by 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr9399454eec.5.1796614710775;
        Sun, 06 Dec 2026 19:38:30 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm40841154eec.14.2026.12.06.19.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:38:30 -0800 (PST)
Date: Sun, 6 Dec 2026 19:38:27 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: joonhoekim <26rote@gmail.com>, prashanth.k@oss.qualcomm.com
Cc: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, heikki.krogerus@linux.intel.com,
        abel.vesa@oss.qualcomm.com, abelvesa@kernel.org,
        wesley.cheng@oss.qualcomm.com, krishna.kurapati@oss.qualcomm.com,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com,
        neil.armstrong@linaro.org, val@packett.cool,
        balaji.kalkonda@oss.qualcomm.com, tvlad744@gmail.com,
        effeffe99@gmail.com, yongxing.mou@oss.qualcomm.com,
        tapas.rana@oss.qualcomm.com, vkoul@kernel.org,
        jack.pham@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] usb: dwc3: qcom: Keep USB 2.0 working in
 DisplayPort-only modes
Message-ID: <axYqM2-CCdKJMysa@hu-petche-lv.qualcomm.com>
References: <20261119124558.1548-1-26rote@gmail.com>
 <awT6qwRVeAuPRBth@hu-petche-lv.qualcomm.com>
 <axEmc_IxQd70AERZ@hu-petche-lv.qualcomm.com>
 <20261203123651.1186-1-26rote@gmail.com>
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
In-Reply-To: <20261203123651.1186-1-26rote@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfX49iCM4m2nRXm
 JYz245+GHuKD5f+DTaaTt5mOhT5GZnG8PzZ/bFJBytg3NTTSgRpAPOlS9sROuchQnr3CG6C0AF+
 Q5pQ6fO9rono/+DuVIrV12tTETnXGJ0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfX4A1FDvphBh3W
 uWCJmcOiuXI3miLRs2PG6AiemrsIUKWttgDfGLD4cFli6WOT60dvyIgV9jRpcFT6uKcc8/39MO+
 pgYMUYLhgg971u+K6fYE3Yvme19cg8m4TYEzo5lh+ftiy3ABKonECoL4LSubzf9hOCgiffNMicO
 ehPCGkX12reUzH1O23e7/sZndsmNQ6iDs+4sd736DMS4XOMioRy9W1yp9imeaznG9e6urdc8J9f
 q5T3LfPxudaDBwd2Is9ag9pV/8t7cU171y3Jwcns09jiQbkp+Y2Oyd0y5OvEf/QyA/vqtZhbn4q
 Ew6VT4B4rHGhjqiXK+Z7VJM2Vwf1d/TarAx+6Sgi6fva7a1quhZaQqv/XRiTcL68ZmAEnAmyAvl
 b6I2b2tjWS4JDZIiu4V9HLv9ddmsWg5Q/n1j+FDfNwCkAFAlM/r1GPnNAjxooa98WD0gyW207Ot
 XGRrPLlxkE7VvREm/+A==
X-Proofpoint-ORIG-GUID: x9B_-6hyuVhFmBl4z5TPv0Qfdsd1YV7D
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b162a38 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ZBDXDFpPSozQmmMQwUEA:9
 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: x9B_-6hyuVhFmBl4z5TPv0Qfdsd1YV7D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070007

On 26-12-03 21:36:50, joonhoekim wrote:
> From: Joonhoe Kim <26rote@gmail.com>
> 
> On Thu, Dec 03, 2026 at 04:21:07PM +0800, Peter Chen wrote:
> > would you accept the notify solution from PHY to Controller? If you
> > accept, do you want to implement by yourself or could accept that we
> > (qcom) implement it?
> 
> Hi Peter,
> 
> Yes, I'm fine with the PHY notifying the controller, and please go
> ahead and implement it on your side. I'll drop this series. The
> Kaanapali DTS patch that adds "mode-switch" to the controller node [1]
> is then not needed either, and the same goes for Tapas Rana's Glymur
> patch [4].
> 
> A few things from testing this series that may save you time:
> 
> - On SM7250 the clock selection in QSCRATCH is lost in system suspend
>   (Filippo's "usb: dwc3: qcom: Restore UTMI PIPE clock on resume" [2]),
>   so the controller has to apply the selection again on resume if the
>   PHY is still in a DP-only mode.
> - Plugging the monitor in during s2idle woke the tablet, and in both
>   tries the new mode arrived after the controller had resumed. I didn't
>   see a switch while the controller was suspended, but I don't know
>   that this order holds everywhere.
> - "phy: qcom: qmp-combo: Leave the USB PCS alone in DP-only mode" [3]
>   (not yet applied) changes how qmp_combo_reconfigure_phy() powers off
>   the USB PCS. qmp_combo_typec_mux_set() calls it, so it is next to
>   where the notifications would go.
> 
> I can test it on the Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with the
> setups from v4: a USB-C monitor with an MST hub and a USB 2.0 hub
> (DisplayPort over four lanes), s2idle with the monitor attached,
> plugging it in during s2idle, and a USB-C hub with DisplayPort and
> USB 3. If you'd like it tested there, Cc me when it's posted.
> 
> [1] https://lore.kernel.org/all/20261112113921.1143-1-26rote@gmail.com/
> [2] https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/
> [3] https://lore.kernel.org/all/20261103135051.1668-1-26rote@gmail.com/
> [4] https://lore.kernel.org/all/20261117113834.925310-1-tapas.rana@oss.qualcomm.com/
> 

Hi Joonhoe,

Thanks for so detail information, let's really helpful.
Prashanth K <prashanth.k@oss.qualcomm.com> from qualcomm will implement it
and send patch set.

-- 

Thanks,
Peter Chen
