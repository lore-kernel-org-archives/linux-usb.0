Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893196;
	b=UnsoEToKEGutDOhGbXb4DC+XP0en+CZPXa4TqcNDSEo6vHhOCsWGrxICHKpYkwy3fT+A
	 nVj3wCeI2e/23mt785e29s5XL4Ae1S4aatTDIio4Dtys2eMNnF8O4h+7t/SYxUyLQ+cbi
	 qx3oy9k4ffv5eYyNUPZRMNgh0JucLI74is9cBTKLwwMxNIgxUkzUlwh645VbbFQgZrx5X
	 Zc9zDGHLRsPsBogp7fusJMphHALjMxvit/MgF4Xp+sjJVIdQxlXviUNeNxrsL5JDvFrWB
	 OFLip62r2WKKmQmKnrnI04scNntjUOCxSm7VHPR/fRj3o7gSpMu5Xicduk6YhOo9sUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1u0e86h8coIoF67lhkSYzfHIpBgASvf9T8eYYutu+0w=;
	b=rCcdTsMyqNKCbRf8rWcBy+jWaABUsk0+Q+IsAFt7E5eJIiIqWfNcoiZrO1DRjICGhOOn
	 ifrrW+23t6RJhxWE2on5wfJhFAfybSGbSWrtLPY2PjiLgY3ANIwKFHdwEYJQTzSw0HIpI
	 fspM/hVaRU3wCE5mbWr1atmsHBre0Bi5xHqBVzpZ/wroGq6E+lOcaIEbVBtQfZBoWOhxo
	 CnldtXReOn6Hsiwveq7vz+AH47br5UOKqug8J/3zNdEzKwBWAZcuZQCmcBoS0S3xEYh1g
	 WUdI4Lt9wJ3c18QZD4Y9juLvlpKH64kCSj9OWfEH9iOkF3lzGYgGothFEUMEZ8EVJ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="k/X5fiYg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bAMcxyxb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57719606A336
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57719606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k/X5fiYg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bAMcxyxb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8KDcR513318
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:59:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1u0e86h8coIoF67lhkSYzfHI
	pBgASvf9T8eYYutu+0w=; b=k/X5fiYgZUe4wxXwOZMc8rthqaiEJZseRisUxt06
	q8JbJpsuSTZcVELHpmuXEAH7+pmAEzKTbd4C90/ldS+vi/d/Xs5JSvxSHeHDlcLa
	+z/JUM4Omc8xy10c/WvonAhm9zbGdBgIy+0PtQUVidyOCgRvX17cJG4HKIUFHSwb
	i3UXtJAzEMyFaZ9ijQ2GGtac8JG96dKv8hfkGmuzHQ9ch2KxpsJxviClTe0ofxmK
	RywCz73M9k22IxlcvufR7rbuWVt03aW/HRY2aLFUy/46oya4zGpNEdQ4Y5KSsh6a
	1buWi5WOfrjD6pZLZHh5FjoVMT56ffDOcHjzccpvbrqx4Q==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k2yqx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:59:52 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a66so4137311c88.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 00:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796893192; x=1797497992; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1u0e86h8coIoF67lhkSYzfHIpBgASvf9T8eYYutu+0w=;
        b=bAMcxyxb4aD7xYtDuI5yus+oHUSOg0ogZRJE2TwJ/ldu5rtyfGbR0yRKi8kav1mrqe
         LziEQjjIsXu1NRTzUzdpUZ/Yb1rIn2aaUxOHZX/0vdGzJOsu72CTtHFcljJWtkmK6+iP
         HNGMoSTZWVPXuloVgBt+HrUdpQ34+WG+aleB+ZHtbebhGaH+X3wD1gw08Q99KXGVhpu9
         jHZ9pfXvFyxiAQmNYXohUOdwsvpfP8V1JRts9c+/9QKrAzZPJ7EE09hCci9grGt/kMPT
         T7BFD7s5iz73KJ8UKwbc1wQeC1dS9v0CwG7f0iajqtGS7mbjffWjZaB4Ur7dQlA7szc/
         +hZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893192; x=1797497992;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1u0e86h8coIoF67lhkSYzfHIpBgASvf9T8eYYutu+0w=;
        b=Ro25TcSr+KA9SwoDQSfnk/tM2Jax76E6yM3u1yZ7iPhk4LUXgaFX11hdaUJHDS2LDt
         W9Rj2LXo159kuqkDSLyMiHOj7E/wqrme55eAnuJyp56GIgsznIZOR24OFtHoCvhRuj8L
         RyEh6nsN0UffxoRCaklSkI1NI1J7XLlXSnawaMexmE8efwmA7pQsSeulemWjyPrIcPoS
         LZ8jILXLlHrDlQz0wEt/iQUeuqiGJ56m1yyGEuc28VQuOeVpO/JZXedEfliyb4CjOgEF
         X5Vrynv1LqJPd9PgFoDMB9wFFBmXB+g8gN3VUMfdbw5PRwjhGnRfB53Sq3tpANjSb9Bp
         AfZQ==
X-Forwarded-Encrypted: i=1; AL+hErE874YA9JGtra83aQjbaRZBImk/VssOYhhF+EHe9aWxuJ8fR24ML1QALmr9Gm7HBM5VL0sTPBGQFjM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8D/BQ0Vzd5wTEJ8/gf4V69fzVRsGXjMnxEiG7qE6DtEfPK1tKo
	k87LEFGT9HBHZTYsj5rbhBJFE2ZODJRYi7Ye7TyJ3clHRBHBWKzAN4b7pzqBLeWQ71p2O39q+MC
	rkj6O0mqs2osC8GBNDglVolLCsmVR8QkXdmR93NtTQMEfYXpy6r4awJg6tEPaMfA=
X-Gm-Gg: AZFdTZc2Qhm2TZhgilbMXCDwjvpAxvZbIUh74nqiWi9TtFcBblLMVKWnZqLHbvKfxzP
	jg5ldYAI0Hq0/DxCwd9YtKjRsKBpJ6jbUUDC+VGUZ7q1azmdYVzNbvAVZdpy9za/Dx9n6ObvqxD
	bjoo8qxcvGyaHZXNdpyHCvAFh7VuA7J6TNnc/V0qdpSv263Tm367hwgA59sCi5prNffhJZtCvG/
	PMSpaDwQTylh4XX3jSAhtA2DtWPgboegR1j95wpmdp3Jbs7qRzcD2h6Dc6HILapvwgfX3PO796Z
	IQxnP97nCY/UMW+tiAfAiomJLJUO/gJns82HQ+q41xyz5E5yYkZgpKxf1vSTJ+audifxGlI4HXD
	UNc0uyVnq21v5p7FuUXWKd73GWgZ2VguNo1lFqtDzDHuc7yzOFnLW5vxkiu/vltQAMk0ml/dSuh
	+iZyg31kj+8t/YQlvF9Y8di00=
X-Received: by 2002:a05:701b:291c:b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b5fe7554cdmr5212561c88.3.1796893191709;
        Thu, 10 Dec 2026 00:59:51 -0800 (PST)
X-Received: by 2002:a05:701b:291c:b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b5fe7554cdmr5212521c88.3.1796893191037;
        Thu, 10 Dec 2026 00:59:51 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm20011346c88.10.2026.12.10.00.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:59:50 -0800 (PST)
Date: Thu, 10 Dec 2026 00:59:48 -0800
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
Message-ID: <axpqBM-sLJAyPzas@hu-petche-lv.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
 <20261209142152.3389756-4-faisal.hassan@oss.qualcomm.com>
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
In-Reply-To: <20261209142152.3389756-4-faisal.hassan@oss.qualcomm.com>
X-Proofpoint-GUID: CtCEhL_7FUOGpB6Px85vriB53mc8NQJc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX4CYIserpESkq
 SSliRAD5m70+PFMK4L+g7BqJyfvM5d/aSescElCf+L3eWkQCFfhXivSq2IgX31GrpCVaeC2V8bq
 AbLtCSFRU3a0LIEyh+ntJWyFo2w9hWM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfXxFzscQMUFgOH
 PJUQNQ9WJBWdsISIm8jkgVerRDN9EQCNI7odZSGz9o/Ro7wkCmlGMZhr7cPVVeC10X8/2jsqK29
 7OKwef1IUSHlC5TmAnVJyf91Ks75BJIzYhcYOks8azw3gjZ8oEeN8weHKm6gXfoyTqCaOvJWhp5
 /DUJNOY4H/xJ6OnwLx8sDc6Kxg8sdMLzDbdt5yE5k+XfxduE2ADK/jLXEbnU+F4QV0h3y4b6NU+
 5zjnqTzBkA1HOlq63ILD/bDj7E9kO/LrVTXJFZl+8AVFvrhTDre6auW+tBMbtpmLXraVC7caQiY
 45YC5yZN1QrObqMPBjFfVVCOAb+OrlL9nZ+CQE2dKDuaLbqphqcD8DwUR5jgooeMvhDFhPI1ONf
 7dpR6zIomB/lW+rg2Fz3fPg65bmbtdJm84WRIf037nayOAy575oDu2Eojm0dAlrSWbc9Tppxqf3
 vWsUG8jpE/G5KYF/xEg==
X-Proofpoint-ORIG-GUID: CtCEhL_7FUOGpB6Px85vriB53mc8NQJc
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a6a09 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=n5ZMH3MR8peVXduWri4A:9 a=CjuIK1q_8ugA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100035

On 26-12-09 19:51:48, Faisal Hassan wrote:
> On SA8255P, automotive platform requirements call for powering down the
> controller's GDSC and entering VDDmin on the APPS side during system
> suspend. The controller therefore loses all of its state across system
> suspend, regardless of whether wakeup is enabled. Runtime suspend does
> not remove power.
> 
> Add a per-compatible flag, power_lost_in_suspend, and use it to recover:
> 
>  - Assert and deassert the controller reset on system resume, so the
>    controller starts from a known state. Skip this on runtime resume
>    as the controller keeps its state there.
>  - Set needs_full_reinit, so dwc3 core powers the core off and
>    reinitializes it on resume. The xHCI host is then reset as well, as
>    dwc3 tells xhci-plat that power was lost.
>  - Return 0 from .prepare, so the PM core does not apply direct_complete
>    to a runtime-suspended device. The system resume callback must always
>    run to reset the controller.
> 
> This follows dwc3-imx, which also sets needs_full_reinit because the
> controller loses power across system suspend.
> 
> Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
> Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>

Peter
> ---
>  drivers/usb/dwc3/dwc3-qcom.c | 46 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 46 insertions(+)
> 
> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 9caf4608bf3c..bc2549923ec5 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -70,6 +70,10 @@ struct dwc3_qcom_port {
>  	enum usb_device_speed	usb2_speed;
>  };
>  
> +struct dwc3_qcom_priv_data {
> +	bool power_lost_in_suspend;
> +};
> +
>  struct dwc3_qcom {
>  	struct device		*dev;
>  	void __iomem		*qscratch_base;
> @@ -89,6 +93,12 @@ struct dwc3_qcom {
>  
>  	enum usb_role		current_role;
>  	bool			has_eusb2_phy;
> +
> +	bool			power_lost_in_suspend;
> +};
> +
> +static const struct dwc3_qcom_priv_data sa8255p_dwc3_qcom_priv_data = {
> +	.power_lost_in_suspend	= true,
>  };
>  
>  #define to_dwc3_qcom(d) container_of((d), struct dwc3_qcom, dwc)
> @@ -437,6 +447,23 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
>  	if (!qcom->is_suspended)
>  		return 0;
>  
> +	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg)) {
> +		/* Runtime suspend keeps power, so there is no state to recover */
> +		ret = reset_control_assert(qcom->resets);
> +		if (ret) {
> +			dev_err(qcom->dev, "failed to assert resets, err=%d\n", ret);
> +			return ret;
> +		}
> +
> +		usleep_range(10, 1000);
> +
> +		ret = reset_control_deassert(qcom->resets);
> +		if (ret) {
> +			dev_err(qcom->dev, "failed to deassert resets, err=%d\n", ret);
> +			return ret;
> +		}
> +	}
> +
>  	/*
>  	 * If a later step fails, the wakeup interrupts stay disarmed, as a
>  	 * level-triggered wakeup line could otherwise keep firing while the
> @@ -710,6 +737,7 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
>  	struct dwc3_qcom	*qcom;
>  	struct resource		res;
>  	struct resource		*r;
> +	const struct dwc3_qcom_priv_data *priv_data;
>  	int			ret;
>  	bool			ignore_pipe_clk;
>  	bool			wakeup_source;
> @@ -721,6 +749,10 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
>  
>  	qcom->dev = &pdev->dev;
>  
> +	priv_data = of_device_get_match_data(dev);
> +	if (priv_data)
> +		qcom->power_lost_in_suspend = priv_data->power_lost_in_suspend;
> +
>  	qcom->resets = devm_reset_control_array_get_optional_exclusive(dev);
>  	if (IS_ERR(qcom->resets)) {
>  		return dev_err_probe(&pdev->dev, PTR_ERR(qcom->resets),
> @@ -814,6 +846,8 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
>  	probe_data.ignore_clocks_and_resets = true;
>  	probe_data.properties = DWC3_DEFAULT_PROPERTIES;
>  	probe_data.properties.skip_phy_init = true;
> +	/* Controller loses power on system suspend, even with wakeup enabled */
> +	probe_data.properties.needs_full_reinit = qcom->power_lost_in_suspend;
>  	ret = dwc3_core_probe(&probe_data);
>  	if (ret)  {
>  		ret = dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
> @@ -902,6 +936,14 @@ static void dwc3_qcom_complete(struct device *dev)
>  static int dwc3_qcom_prepare(struct device *dev)
>  {
>  	struct dwc3 *dwc = dev_get_drvdata(dev);
> +	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
> +
> +	/*
> +	 * Resume must always run to reset the controller, so don't let the
> +	 * PM core skip it for a runtime-suspended device (direct_complete).
> +	 */
> +	if (qcom->power_lost_in_suspend)
> +		return 0;
>  
>  	return dwc3_pm_prepare(dwc);
>  }
> @@ -946,6 +988,10 @@ static const struct dev_pm_ops dwc3_qcom_dev_pm_ops = {
>  };
>  
>  static const struct of_device_id dwc3_qcom_of_match[] = {
> +	{
> +		.compatible	= "qcom,sa8255p-dwc3",
> +		.data		= &sa8255p_dwc3_qcom_priv_data,
> +	},
>  	{ .compatible = "qcom,snps-dwc3" },
>  	{ }
>  };
> -- 
> 2.34.1
> 

-- 

Thanks,
Peter Chen
