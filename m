Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182514;
	b=QPvrPpig02cMLj7ky+TyxWuxVT16hd6Xkx/jVaCBNO+E8muy8uUYiM0imZ/QjvxCfRB7
	 tcC/fpfjNkGt6TxAxwzNync8Ht8dw0SlHXFZ+041PYxaqorKY3VyLvyrfVHif9R9pVDhn
	 0H0aG5svvdt8haq6GXOxqrUEd6yS7QfOSTMJizjJI3vX40mK7oXU2akIoVaqdkU8K1oGr
	 FUsGjxNZ1llONhwZSq9MbFW/IDAxMYYj8p4Rni6bgyAfrFSdIZSlf6Yzt1P1RXQ/wgPZs
	 KiIcRs/IH8mZWK6enTLOWhwVreWazQm+hGM+/8B+5268eOsB0LUQtz+WvbMmOoTdJUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Us8X1ZI2embABM2ur4ETT9EQZFfA1A6ayAraf2yTEjQ=;
	b=LQoYY60Kp24xY9MUc6HORGx5P/KRZHJegcszOtRH3eK2458ixGeMdVfClXpasgNSw3KS
	 KhIywRRYx8yzSfk4TrZkNAG9ZKAKGvjgqRbHMaDSXp3fE2NBM1mkevxA1w302EIygJHfn
	 /8RY4N9L1xt/UE7jqjO6Jnb0h+Ww3THCD5BGM8LSjUWstRg3YYdp1OPoWyJd/upkVe4BR
	 LwBFIeHLsa7Fx1QiNiKaq8kq3V1E6F5ee/mBdkKLGHBiJqltzaK17vF9pfFWeCS2CDPx4
	 tuMIu6MH6Q1bhWc71vWgmy9nvZsSwtX8BLYgkYGH8IjFyqMEsHnPZJLNO0sa5ymoLcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pIjSArpU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QMxIE67J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF56F606A31A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 03:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF56F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pIjSArpU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QMxIE67J
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u23x3583798
	for <linux-usb@vger.kernel.org>; Wed, 2 Dec 2026 03:35:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Us8X1ZI2embABM2ur4ETT9EQ
	ZFfA1A6ayAraf2yTEjQ=; b=pIjSArpUl42xvffnMqSQaz9/PSt8BAPfoCQmZ5t4
	rN6BPKlBeie/MfeiPf+nKtxuS5Fvef0KGNIs947kFTUODCW/xsuBhT2wyG/PNAtg
	nJd/xXv/2tRN7IFa7JoUCgAT/V9f7oIYXoEQ91BP51Cx8zk7n5kTLnZXvK++X7qQ
	n+fSEUP9kl2p+WWMtO/I4Pd7YPl1850sICOb7MxJrm0tu7k0zXZ+yLux29TRJBDw
	rWCW8Yw9uTkRSUXGpcz2bZBalJiwQTIOOGXu8JBVFDXcbuuDQpm+Klgu6QP69cPa
	65AZfi+2gQSZmq8ftobH8qtecd+u/dOUNboYQLSRWatfPA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vj8fn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 03:35:12 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5b37993ecso6884265c88.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 19:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796182511; x=1796787311; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Us8X1ZI2embABM2ur4ETT9EQZFfA1A6ayAraf2yTEjQ=;
        b=QMxIE67J59uvyEa9iGtGKMiuNImWdawaqfV0G6DoIoxuRmoYprGL7uWH5fPSDkOPyh
         aJgcsR2jP278TDE2ZFxK8UgI3yBRbJ7O5o7cdawGeizbGj+bndHs5Stkq6r2WsMV8qwF
         oedrDiLsI+4boaUxKG/NadzyUQzX9giMq4Fa7MRrh4QIc2CqNIx6ydHVkzE7IEjkVHr7
         S9NIUeCsnzYuwgsdhayTdf7geNwlHVjlkOaDxiR9c1S4UgmHio4dwhxhhd+zP3ilbah1
         y9bd2I566bub+KhHvbA2qZQ0MYoBu2Ccf3F1yF9BJwynbIok9Lf0jqGaRQ7ffctlOTC2
         w8/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182511; x=1796787311;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Us8X1ZI2embABM2ur4ETT9EQZFfA1A6ayAraf2yTEjQ=;
        b=znu4Kp4c+ARWUAMHqF4bnvN3cMD/o3mMTb43ChAVviErFqiFAFlT4ahFL/RxTOPPKe
         dJBYAv1DsAk3WwPW1TPXMAoXdwJfRm2rNMMxhdv0Fl51gLb3vKwG7kM2ZvopOECCkK60
         dcaGp9KJDCNxVJ9MFx8dZXwY/xUHbCgriuJptdWsKq8x/cP8j8yUY9Hq+OCrgmUmUhBQ
         8tid44yoTCF7NIgU+W9TWVVpafak3LQvFcy9I+LaTR4OaI23fSGS4mzAmQNfQeaDMyCi
         a4BE7iyNK7Oy+gURlxAWgUVvfY3b/VcwGU/OEqsDyiQAwp05fvaW/cgLG6rkUOaO18yL
         uZfw==
X-Forwarded-Encrypted: i=1; AL+hErHlAMQ+T80Ojn+nH3jbPT6a5lSuZunxzF0bYQROJzGGUNV0sp88Cu0ZiAcRaXYyywhxyCxrRw1k6oc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/s2MlM18fZ5aT8oSbDIl16ZgO7X0bsnsOY9HcvgL88OrfdtLlT
	OfDPACDc2og9KrfWi7GTzotBnXAZH+MvyTXWadizz9LiZhclUbYqKIfEMct2ZO8CQXt5ME1TLSw
	en5PbkHwKPsctweuk0SUDJT36oi2v9+blV8HkhkcqdneshNCvBjcKOp/MPqPmcQs=
X-Gm-Gg: AZFdTZeTDP+2XczUWTRd1PDuiP1GySjZyh9V0VWpk/DY6rWS9dpIaJrR5TyZWpYRkhR
	y6XruykD+pZufIJgsXTzWYeko6gPP7Q6qEM+4iecb4IkG0E3JCmdn/6pwkbrWQLurFOIJ/aWt1e
	qwbsWpgSw9yHAr+l4Sq73eYW7e8p3CPVTn2nFc9H/RrCTY+vY1B7TWSeOesgVpEt1KWWAIIKQd8
	qRZoO518F5tVPqD2Nib2RWyWCGoIhsBiMZHyI5TzIlMklB92+eX/BeXY/R7vl+Ikm8xjhVrrH2A
	6X3IUgs3MunsLu9z9HGStYAGjnP0Zy20U6Mo334s6jvqCBd0NHqTwFGA4FDANCJmrv4itGdXaD7
	cc0DRcjXrnsGkr7J/rLOo5/6NgTrOiMkxaYO9iI8gjCplb5GHk0hEHVxfhWk98AHapArh2EJPCi
	zuBxcdA6CSr6J7UFwJ4zzJ
X-Received: by 2002:a05:701b:4558:10b0:1b3:b4cf:8f18 with SMTP id a92af1059eb24-1b556926cfbmr39258700c88.41.1796182511324;
        Tue, 01 Dec 2026 19:35:11 -0800 (PST)
X-Received: by 2002:a05:701b:4558:10b0:1b3:b4cf:8f18 with SMTP id a92af1059eb24-1b556926cfbmr39258681c88.41.1796182510816;
        Tue, 01 Dec 2026 19:35:10 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm86491762c88.15.2026.12.01.19.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:35:10 -0800 (PST)
Date: Tue, 1 Dec 2026 19:35:08 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 2/2] usb: dwc3: qcom: Vote ICC DDR bandwidth based on
 connected device speed
Message-ID: <aw-R7DINHX119b3f@hu-petche-lv.qualcomm.com>
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
 <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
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
In-Reply-To: <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxMyBTYWx0ZWRfX/8yJ2RE3SL7R
 kyxu+P2mKUnBpBTL3d4Elf3a50rucUfWft/++FIMi4Tpre6HIMV0XVzWKuvTSnXLDZra2lqXBNM
 9EGCSd3UiZR3apMQefksj8ly+SO3PVLCvPjbzL4boyy2ypjxOX1sjKeZOrmVasVWopjYL/tO16g
 mgzhP2LqxCQtariGWurR83VjJ5LVHsoCsf2Hk/rioTq1OfSsQiLJKBoNJHY8X5+LC75dYvxeuZh
 cAT/ZmKVlR8c3gQaX7e/JMqRuagNqhd2Vl/NDItfyAXZ5W3sYJuYAoVejVJ1lLVNR/RkW5fgA+M
 CqiOzuq/oJxp5v/hMm91842MawtuK3Zi59hcdecqGwor2Cr5GdtgRUZMZFiwCmMlSXMam5NmQFw
 YK2vSk6trgduDBV2FszAxSsIyGfBP9mmHUQ/r0fQobPVgXM7Adan89NRUAxS9K8VGVTn+04j5vo
 4iQUONYFgyr0DXjGN+Q==
X-Proofpoint-ORIG-GUID: 5AJZ4ydpLtwd5BQKPpmhlGxdXG92zzc7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxMyBTYWx0ZWRfX4FzNVZ3yITpG
 iO+dfJrrg/QIrhI7yKQfO2Y9opLaiH9OkMv4ChQ/+8q6P+FrR8GsQ7sCJmFdz0IiGdWo/D8gXUI
 g6pKrFIhxoqFHgl3YhlIdYPqWeyaBi8=
X-Proofpoint-GUID: 5AJZ4ydpLtwd5BQKPpmhlGxdXG92zzc7
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0f91f0 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=bXUgLIVcRQSiyoUw_O4A:9 a=CjuIK1q_8ugA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020013

On 26-11-30 23:11:13, Krishna Kurapati wrote:
> In host mode the actual transfer speed is not known at probe time. The
> DDR interconnect bandwidth has historically been voted at the maximum
> (SuperSpeed) value unconditionally,

No unconditionally, just according to static max_speed.
       
> +static bool dwc3_qcom_is_ss_rhport_connected(struct dwc3_qcom *qcom)
> +{
> +	struct dwc3 *dwc = &qcom->dwc;
> +	struct xhci_hcd *xhci;
> +	struct usb_hcd *hcd;
> +	unsigned int i;
> +	u32 portsc;
> +
> +	if (!dwc->xhci)
> +		return false;
> +
> +	hcd = platform_get_drvdata(dwc->xhci);
> +	xhci = hcd_to_xhci(hcd);
> +
> +	for (i = 0; i < xhci->usb3_rhub.num_ports; i++) {
> +		portsc = xhci_portsc_readl(xhci->usb3_rhub.ports[i]);
> +		if ((portsc & PORT_CONNECT) && DEV_SUPERSPEED_ANY(portsc))
> +			return true;
> +	}
> +
> +	return false;
> +}

There is a similar API: dwc3_qcom_read_usb2_speed, would you modify it and for getting
all speed usage?

Besides, please check Bot's comments.

Peter

> +
> +static int dwc3_qcom_host_notifier(struct notifier_block *nb,
> +				   unsigned long event, void *ptr)
> +{
> +	struct dwc3_qcom *qcom = container_of(nb, struct dwc3_qcom, host_nb);
> +	struct dwc3 *dwc = &qcom->dwc;
> +	struct usb_device *udev = ptr;
> +	struct usb_bus *ubus = ptr;
> +
> +	if (!dwc || !dwc->xhci)
> +		return NOTIFY_DONE;
> +
> +	if (event == USB_DEVICE_ADD || event == USB_DEVICE_REMOVE)
> +		ubus = udev->bus;
> +
> +	if (strcmp(dev_name(ubus->sysdev), dev_name(dwc->sysdev)) != 0)
> +		return NOTIFY_DONE;
> +
> +	if (event != USB_DEVICE_ADD && event != USB_DEVICE_REMOVE)
> +		return NOTIFY_DONE;
> +
> +	/*
> +	 * For direct-attach devices, new udev is direct child of root hub
> +	 * i.e. dwc -> xhci -> root_hub -> udev
> +	 * root_hub's udev->parent==NULL, so traverse struct device hierarchy
> +	 */
> +	if (udev->parent && !udev->parent->parent &&
> +			udev->dev.parent->parent == &dwc->xhci->dev) {
> +		if (event == USB_DEVICE_ADD) {
> +			if (!dwc3_qcom_is_ss_rhport_connected(qcom)) {
> +				dwc3_qcom_interconnect_set_ddr_bw(qcom,
> +							USB_SPEED_HIGH);
> +
> +			} else {
> +				dwc3_qcom_interconnect_set_ddr_bw(qcom,
> +							USB_SPEED_SUPER);
> +			}
> +		} else {
> +			dwc3_qcom_interconnect_set_ddr_bw(qcom,
> +						USB_SPEED_UNKNOWN);
> +		}
> +	}
> +
> +	return NOTIFY_DONE;
> +}
> +
>  static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_role)
>  {
>  	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
> @@ -617,6 +689,13 @@ static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_rol
>  	pm_runtime_mark_last_busy(qcom->dev);
>  	pm_runtime_put_sync(qcom->dev);
>  
> +	if (next_role == USB_ROLE_HOST) {
> +		qcom->host_nb.notifier_call = dwc3_qcom_host_notifier;
> +		usb_register_notify(&qcom->host_nb);
> +	} else if (qcom->current_role == USB_ROLE_HOST) {
> +		usb_unregister_notify(&qcom->host_nb);
> +	}
> +
>  	/*
>  	 * Current role changes via usb_role_switch_set_role callback protected
>  	 * internally by mutex lock.
> @@ -749,8 +828,12 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
>  			qcom->current_role = USB_ROLE_DEVICE;
>  	}
>  
> -	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
> +	if (qcom->current_role == USB_ROLE_HOST) {
> +		qcom->host_nb.notifier_call = dwc3_qcom_host_notifier;
> +		usb_register_notify(&qcom->host_nb);
> +	}
>  
> +	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
>  	qcom->dwc.dev = dev;
>  	probe_data.dwc = &qcom->dwc;
>  	probe_data.res = &res;
> @@ -789,6 +872,9 @@ static void dwc3_qcom_remove(struct platform_device *pdev)
>  	if (pm_runtime_resume_and_get(qcom->dev) < 0)
>  		return;
>  
> +	if (qcom->current_role == USB_ROLE_HOST)
> +		usb_unregister_notify(&qcom->host_nb);
> +
>  	dwc3_core_remove(&qcom->dwc);
>  	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
>  	dwc3_qcom_interconnect_exit(qcom);
> 
> -- 
> 2.34.1
> 

-- 

Thanks,
Peter Chen
