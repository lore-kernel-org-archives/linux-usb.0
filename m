Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897072;
	b=AvQSTs+RBVN6tpJ1WxeSqhL3Kfzwg/yFKCfslGurEub/dskKKc6ymcUiGmY1sMMhFdTS
	 14yF0iZcTmqyr844a8XQMZ+fB1K4h96HFmcOYQItaGWb6FsbmBhZijUdeVfxI2tmPf8/u
	 sm5SspVlX2QFgp1fEv/m9NTCnKx/lKC4uDiZ4g7mNNhdh7ybfjhi4r15jEIj9+Lebi27J
	 S+UP9KGKeLnsaUxMMFDcbuw4Gmmzxv3pEJBVfNGASMpmEX6IHBQTmlMmHrMFpepYGj0Xb
	 ejZ5pbIDfrV/aFlJYNYBcDjUCdHk6/RpFY3d4D1V/x2nc00CtGyfIYzdOG8ycFXrRoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EvvDBXx+lReKG/hAcEFXfT7mAnxe7KF5lbPauuzsprE=;
	b=tk7doULvIcReQ555nM1XpjGczWLglbUDsw07JnualsMLYUNzCxXr8KYUTT8JHb2W5kYl
	 GJGyGqH4ljBNLWAMsqRwrV4f93U7HK013LLkShb2DNM2B+266oQCJQ21peskl5gix2IwR
	 ZOqXlp6ZGApqqy64x+GgR2Ana3zz/w7eOHY+H46kZ7AEsjBxrYE9NRJRHRHgfmAA4Jc7y
	 HGXiZb7aVlNoRZ0byRBSLtUobb2EmGb+N/sm4NEseWQAqsYhjztENbFRkkMGDelDkNayd
	 fOEeUOXJG3kD4rNpnVrc6yLqFUi8SdAH3H3+aBXX1ma27og1FKClXBoMRZLTBxqBj4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XvdfKDeE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XA/bq69A";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F66606A699
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 10:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F66606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XvdfKDeE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XA/bq69A
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J6rf3177979
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 10:04:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EvvDBXx+lReKG/hAcEFXfT7m
	Anxe7KF5lbPauuzsprE=; b=XvdfKDeELV4lecl96uyJLn1HwBZVsdiY+Pb4aagJ
	Rzkj13Tx0KADCNRn0CjEjwTsMzHKZiOIuKfXdLaroa5277pCL22sgx/NG9/kgu+a
	TOfQUBPwhdvPF78IyucnzFY47neH90iPzr+sdU2hFZWoV8u4tsaj2Qxn54m9UNr9
	sEbQWic3GC4B2c9Il+1G5Hyye1lPQ+WbFufQ/ShZJGNjne7+CB2gdeSeD0dXC7lc
	n/kTOk2mw1tbUUA54WxCpg2X84KI9vN0tDBs+ileVaEKZNmmczG7TXbS55DRTK3Q
	i4Tz1jQdklG9CnU/WfcjYEBT2LtF8IeizNsd3AWvZCcvjw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gm0d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 10:04:27 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387568f8f14so430427eec.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 02:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796897066; x=1797501866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EvvDBXx+lReKG/hAcEFXfT7mAnxe7KF5lbPauuzsprE=;
        b=XA/bq69ALti81Jpgvr8gXfF6/PZ9OpQnowkxh6aEVz6nJhThxIiKqjnDIzSglieBX2
         izSrpocN95V7qyOWzd55U/nknMRMDTvSZTh9QY14aYxwV4CYtQIWNFaMvbSs7O+lYTOb
         aCuPkyWrWkx+tE+OT92aEddRcTGmhyt0kGAvs69yyV0KIRIgde/vwkKuL3HomddIGP+/
         N11afXOIPtEmlbq6Zq+z62VwiUJosJBqVGMB3RHE6HAQdloG6gOy/ENTn9GvXUT71x9p
         NhLvX9Jethpm4CjlunTopouDMzkep4Qz4sCbulCVcoh0ITEWFVdwvCC7Ta8+Gs90LgsO
         86BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897066; x=1797501866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EvvDBXx+lReKG/hAcEFXfT7mAnxe7KF5lbPauuzsprE=;
        b=fxrQP4GOd0L+fDYBL9uzvd5nFxHZ5Kl+1fbs3o/sotbMgkmR/ug/yUhRL2QcK/VhJO
         NRVgax/OUBiEHjXezkHg7yqAF1QAxxcjqC/vYrOX5NfLPMcJH3rAM45nv4l/ZylfvfiR
         kzGL18MwIlFL8lk58ekcesKKOeC75etf6sYBp17dFDp1eJnwZDU6M1/6ogYR9MnzQVep
         SZ62IUhZsis3LAdBs6ApnKuF0uyJU1u4qpNN7hLpBTwbH8RrnzsaK4EgQ+iiTzAy+loK
         zMcDJV0S6iwU/tRW008kccpz5eTYT5M+ZBl5FWbYEKtoTLzxQy2BtnRs7F2+TnXxqJnt
         3mCA==
X-Forwarded-Encrypted: i=1; AL+hErEKMpqAWRNXVzoXoUxEMNnSwMkKvJ3pm7dHDgezrdBf0TosHRzBYnMNWgC2eohxU3yy08zJYnuybJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uESbkupnnaLaY3tQb76rGbOjTlxmUP2JtMTKQQlPjhBNJ8qS/Fw
	i2xbVuTMK0QJZLjETxgtME4AlMpAXTzHcmaWKe4qRp2fCxTYbWxLg+p48+eZviNm++JjC7S1/5P
	sO2UfZsoaSB3v6QxGG5/WUp48kYTEpmF7ypsCim2u1r7QRRKa8FBfi3tKiECIP5k=
X-Gm-Gg: AZFdTZd8eCtzHl9rrIGazQM9qxfZewQMinU2Tvs7u4FXZiYw6SSqmMyTRlawMmGOFKf
	NCSsG3BvSQBiWnwPZcubBEv7iVBS0r2aC009uA3hdUboZfYUjPGgZryPTlP/48S8gzZuI3XcWtP
	BKriDnaWA/9CwrMZYYx4t+koC29B3NPs4YnvZ+hCRhkEh6Y8w0zgS5MTFlhdiPULXxlPa6E/xA6
	tJoLJCVf1bzNniI/qe6JOKEIdHeJbfKAqBjquEmsJKdxCzR9Nd+2sJ7jN55onK6us5U2MRXDfcB
	trX+N1a373ioW8dFei/rwcYpUGji4QRJRUMaPDPDDbvwNCP1EevELMIeUNKdaNYZOc0gTUuLsHe
	wjrTxsMVFGa5xFcVifTdY81cYtZM/rxb3U6h09igGun22cl7yfeXXHrk445O4KJ4GSK4c/PWBlq
	dKs8rFo6YnczOiHtDFSAaRXw==
X-Received: by 2002:a05:7300:8cac:b0:386:1920:ea0c with SMTP id 5a478bee46e88-389bc408bfbmr6926358eec.37.1796897065703;
        Thu, 10 Dec 2026 02:04:25 -0800 (PST)
X-Received: by 2002:a05:7300:8cac:b0:386:1920:ea0c with SMTP id 5a478bee46e88-389bc408bfbmr6926321eec.37.1796897064985;
        Thu, 10 Dec 2026 02:04:24 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm17321990eec.16.2026.12.10.02.04.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:04:24 -0800 (PST)
Date: Thu, 10 Dec 2026 02:04:22 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: Re: [PATCH v6 3/7] usb: dwc3: qcom: Recover controller state after
 power loss in system suspend
Message-ID: <axp5JrP4PP9lbJdy@hu-petche-lv.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
 <20261209142152.3389756-4-faisal.hassan@oss.qualcomm.com>
 <axpqBM-sLJAyPzas@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <axpqBM-sLJAyPzas@hu-petche-lv.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a792b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=G5eTq_TkBBLtOxkbJPwA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: ews83fPlHBLO4K71Sb2VSvhQnVJzlU8c
X-Proofpoint-ORIG-GUID: ews83fPlHBLO4K71Sb2VSvhQnVJzlU8c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX0yY+h4qr9FZX
 TEbkrphD+eZb0fyBjhYFQFUNKR4OLvUBVLN5vxdi+KNnbmibWWPVGazwA+JwPqy9yExo54/HavC
 NlJQjPI530E6HeOFeyjadpXz1+x3HGjp+BGQ8p7npB713ofOffoZeAShg6bM1Z5a992u+c7tniM
 7ap+Zo2YaIcqx6DLOkwsyaWcrol2Dtxt3aFrXkUGF08H3ixXOmvV8ubb2sXcrKCpkx/7jEnuqrv
 Hu5iBGu7pxKb17Vq9bwRZJrAZptxRuK3hSlCxvV9zjG0ZR8qDxq2G0Vq4oKZEDpwajbYSV+bYzC
 TOiJTfrq5T+XYJPsjuIz/0ZvvO4nmspJbAuCqoLEfnfH2ooQ9DPyADrqF+UNNwxs4WNPUbF0tGB
 tQAOsS5X0ZadUfLHJpfKw1dzESbtCTS9Sd7F4OJIpW+/jxdjHnHmp3DWKAHb8NJU4CpGoldF7nU
 8zy5PukckM6xKHptMFg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfXxMyBfwEssCBW
 EuoeDQkwlKgjPXhaQXim/SWXmClG3i9V1CJQXoa05PveslPHT4D20ZgtId14BDAbefJNWFY8h2m
 KctfyL4tUmIyIvCu6IzP+MdYVVZx/lc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100039

On 26-12-10 00:59:48, Peter Chen wrote:
> On 26-12-09 19:51:48, Faisal Hassan wrote:
> > On SA8255P, automotive platform requirements call for powering down the
> > controller's GDSC and entering VDDmin on the APPS side during system
> > suspend. The controller therefore loses all of its state across system
> > suspend, regardless of whether wakeup is enabled. Runtime suspend does
> > not remove power.
> > 
> > Add a per-compatible flag, power_lost_in_suspend, and use it to recover:
> > 
> >  - Assert and deassert the controller reset on system resume, so the
> >    controller starts from a known state. Skip this on runtime resume
> >    as the controller keeps its state there.
> >  - Set needs_full_reinit, so dwc3 core powers the core off and
> >    reinitializes it on resume. The xHCI host is then reset as well, as
> >    dwc3 tells xhci-plat that power was lost.
> >  - Return 0 from .prepare, so the PM core does not apply direct_complete
> >    to a runtime-suspended device. The system resume callback must always
> >    run to reset the controller.
> > 
> > This follows dwc3-imx, which also sets needs_full_reinit because the
> > controller loses power across system suspend.
> > 
> > Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
> > Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
> > Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> 
> Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
> 

Oh, sorry, I have not checked sashiko's email again, I checked the email
sends to or cc me, but sashiko's reply only sends to author and mail list.

Faisal, I think both issues sashiko reported are valid, would you please
address them?

Peter

> Peter
> > ---
> >  drivers/usb/dwc3/dwc3-qcom.c | 46 ++++++++++++++++++++++++++++++++++++
> >  1 file changed, 46 insertions(+)
> > 
> > diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> > index 9caf4608bf3c..bc2549923ec5 100644
> > --- a/drivers/usb/dwc3/dwc3-qcom.c
> > +++ b/drivers/usb/dwc3/dwc3-qcom.c
> > @@ -70,6 +70,10 @@ struct dwc3_qcom_port {
> >  	enum usb_device_speed	usb2_speed;
> >  };
> >  
> > +struct dwc3_qcom_priv_data {
> > +	bool power_lost_in_suspend;
> > +};
> > +
> >  struct dwc3_qcom {
> >  	struct device		*dev;
> >  	void __iomem		*qscratch_base;
> > @@ -89,6 +93,12 @@ struct dwc3_qcom {
> >  
> >  	enum usb_role		current_role;
> >  	bool			has_eusb2_phy;
> > +
> > +	bool			power_lost_in_suspend;
> > +};
> > +
> > +static const struct dwc3_qcom_priv_data sa8255p_dwc3_qcom_priv_data = {
> > +	.power_lost_in_suspend	= true,
> >  };
> >  
> >  #define to_dwc3_qcom(d) container_of((d), struct dwc3_qcom, dwc)
> > @@ -437,6 +447,23 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
> >  	if (!qcom->is_suspended)
> >  		return 0;
> >  
> > +	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg)) {
> > +		/* Runtime suspend keeps power, so there is no state to recover */
> > +		ret = reset_control_assert(qcom->resets);
> > +		if (ret) {
> > +			dev_err(qcom->dev, "failed to assert resets, err=%d\n", ret);
> > +			return ret;
> > +		}
> > +
> > +		usleep_range(10, 1000);
> > +
> > +		ret = reset_control_deassert(qcom->resets);
> > +		if (ret) {
> > +			dev_err(qcom->dev, "failed to deassert resets, err=%d\n", ret);
> > +			return ret;
> > +		}
> > +	}
> > +
> >  	/*
> >  	 * If a later step fails, the wakeup interrupts stay disarmed, as a
> >  	 * level-triggered wakeup line could otherwise keep firing while the
> > @@ -710,6 +737,7 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
> >  	struct dwc3_qcom	*qcom;
> >  	struct resource		res;
> >  	struct resource		*r;
> > +	const struct dwc3_qcom_priv_data *priv_data;
> >  	int			ret;
> >  	bool			ignore_pipe_clk;
> >  	bool			wakeup_source;
> > @@ -721,6 +749,10 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
> >  
> >  	qcom->dev = &pdev->dev;
> >  
> > +	priv_data = of_device_get_match_data(dev);
> > +	if (priv_data)
> > +		qcom->power_lost_in_suspend = priv_data->power_lost_in_suspend;
> > +
> >  	qcom->resets = devm_reset_control_array_get_optional_exclusive(dev);
> >  	if (IS_ERR(qcom->resets)) {
> >  		return dev_err_probe(&pdev->dev, PTR_ERR(qcom->resets),
> > @@ -814,6 +846,8 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
> >  	probe_data.ignore_clocks_and_resets = true;
> >  	probe_data.properties = DWC3_DEFAULT_PROPERTIES;
> >  	probe_data.properties.skip_phy_init = true;
> > +	/* Controller loses power on system suspend, even with wakeup enabled */
> > +	probe_data.properties.needs_full_reinit = qcom->power_lost_in_suspend;
> >  	ret = dwc3_core_probe(&probe_data);
> >  	if (ret)  {
> >  		ret = dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
> > @@ -902,6 +936,14 @@ static void dwc3_qcom_complete(struct device *dev)
> >  static int dwc3_qcom_prepare(struct device *dev)
> >  {
> >  	struct dwc3 *dwc = dev_get_drvdata(dev);
> > +	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
> > +
> > +	/*
> > +	 * Resume must always run to reset the controller, so don't let the
> > +	 * PM core skip it for a runtime-suspended device (direct_complete).
> > +	 */
> > +	if (qcom->power_lost_in_suspend)
> > +		return 0;
> >  
> >  	return dwc3_pm_prepare(dwc);
> >  }
> > @@ -946,6 +988,10 @@ static const struct dev_pm_ops dwc3_qcom_dev_pm_ops = {
> >  };
> >  
> >  static const struct of_device_id dwc3_qcom_of_match[] = {
> > +	{
> > +		.compatible	= "qcom,sa8255p-dwc3",
> > +		.data		= &sa8255p_dwc3_qcom_priv_data,
> > +	},
> >  	{ .compatible = "qcom,snps-dwc3" },
> >  	{ }
> >  };
> > -- 
> > 2.34.1
> > 
> 
> -- 
> 
> Thanks,
> Peter Chen

-- 

Thanks,
Peter Chen
