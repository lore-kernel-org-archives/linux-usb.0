Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891690;
	b=1oDwMhmGRjXg0LXUcf6aYoNac+yExu1KFrW2AGjydS7o5SYAinuR4n0/QJ2ikCEeH/y2
	 jfM91xkFWVX+0qQjaF8kP9PNXnnuWK2/SrmtjYX0QXRjjcH2C66nNldVV8p1gBO/3axoH
	 AWX+7PVNG5wqCUu2CUnuUHDR7JmDLUVs4Kb0qbRUxzYtCVDPcSODV2Ykv/J7COya7RyBA
	 fNT/3SKnTkW3AZ0kMMkvLeEo2Rg/33LWRVTKvqiVsVUYXZ3P9Nmp+/2vdW4bdfyDLeINK
	 Q1WfSubLXYzBI38KwlxtJ8OYKQTYg2vGjd4zj/jQHK5Rjn0rT2HwfDWkTMg4AflydIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mfKJaqnnx0ZJN5HOp0vkvDsz1i6YHJxiYreAQKS8494=;
	b=Y/b0X0qbbByeOKYkHB3lNQl4NNkJav1V3k+lUcKMObwuviw1lVUA84mUJaHnERlUEJ5y
	 H5gvUPHN5l2Cf9dRJGAFb0gUc29NBWgkT7badQ3dTYaphUDc77leFU5KRFOiEFmcuszN3
	 lXFqVQbFze4ULlhH0/7sVP3wy2xet/VfvN6UEyjR6dJ/+dWDbK+9VA2FJIqNa8vXI02kR
	 tQUZ9OmrROSOZF3zNQWsvqRN6oEMFiLQO1uNb8kAumnUYk1woiOmd0OOPFo95BiQGxRrV
	 X6bLp2KBITgD2LAoulKqMUtQB6L55y7Dqzoq0C01+bxQ99ZgjphzevxDrmLcBzm10PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="edv5le/z";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCQdP1aF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5223606A32F
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5223606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=edv5le/z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCQdP1aF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6GVqg217749
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:34:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=mfKJaqnnx0ZJN5HOp0vkvDsz
	1i6YHJxiYreAQKS8494=; b=edv5le/zRG4uraP7KVDc2Z7QuYa1Dmlgm0rGizx5
	AWRTx6S0vIX0SDGxDY6AOz25pgImM9SN5/v3ZTSSr37cjNQIziYTJDT1NTK6D/JI
	/qGLOcHm/ZPeWJZU5F1wl32OP2mVEO5j6xfaPqAyRJgMGz4N1C1V/HBV7ML9FQsC
	/4w0SE/CR7mu7wOz2T9a9ask+lUTOwOLOTWXYSHBobH5QypD4P0ty4Ar781KzCEe
	L2Us0lGa5HaBUXMyszwpfZeDwHna7oZ4ZyDQvSjemBqCNb0NRWwlBwsRXGJdD56Y
	jkVK7fP6L4y6qZEQMxNgrbi3SJsMuj99q22xAp6BkL3G9A==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqktvp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:34:49 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso3300850eec.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 00:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891688; x=1797496488; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mfKJaqnnx0ZJN5HOp0vkvDsz1i6YHJxiYreAQKS8494=;
        b=NCQdP1aFsNRSVYlJnqJDx0iqDZneOb8HTGXQcsqJeBIZlhWp8b9yzYaEMomK3DtNcK
         xVQUAJYKkmYPk135PHGcmZYQLwTY1cf+pHOVu4E/xO8wnonCS8ThMB/Y2cwgJX5cqJtw
         htSVwztbvAW0Rs4QaBsk8x/R1X6WGjyDBjZR0Xd1MoUqJlUfzeekBNyFdU4GSHn2ENOk
         DVhvGf/dk4f+0z5O9VBB7iplFuG3wHY6ui7TuIFz6eQXQCCAXE5nw3jnUeDI5tQL7mNs
         fKYdARyxaIi8eLVSey9RhnLPyWUaDfR0CGrKapT8CqLneQFUtP2p+cWqmeZl8FplGZcK
         YNAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891688; x=1797496488;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mfKJaqnnx0ZJN5HOp0vkvDsz1i6YHJxiYreAQKS8494=;
        b=vEqsKrJtL8zkBlFe6Q/I0XrrA3tjopABv6OVrTRNl3tqd/HTl85cJ3i1mecI4fd2qu
         Bo1PTMWDrMJzwxf67mjOUvDrCoQnYQLETCvrDbGCC/xbVIhTUk5ikdRTVQ+U794ESk5J
         kIz1LPv9NI/oZy8xlAJGOaL3V/xb3o58qiBuaPegM4bCPtTrwwvsrjG3P5L2NHmQG9uW
         YkdBFbHeGpPSNkXfewmnmUlKABf32lwro2Kzb1m6OFEERAGhIBybbTOxLVo6nvUwhMMH
         2Igtboh4h1IZJiSi6wYYHbZ2aoEoNpjUW9LUf1VKC2Q3utvMOZjP44te41qW5Fyn/tpH
         w5OA==
X-Forwarded-Encrypted: i=1; AL+hErE8vaTaEDbUETiRyVlUyB2flq9COrVQPyw38eZiZbadPcTDNgutaPEBe4KiQIwGXBpgxczB2mNsGTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaBc4yTLnfzD99zIiiljOM3wxXgk4ISG4LvYBZdoPYVpA4a0vQ
	PR/wdVCAS50g9gR4FUuSiV/6Ops2t8YX7sntZxH9mkvKcH9uH5TwqkoKMA8NBuOoPvEqM0M95mb
	Sdem/dBKZc+uZeb2A+JTU8c/lPQO1p+aDnWlz/5qEyCXADf0fCpZnFJouaWG6mp4=
X-Gm-Gg: AZFdTZdqhrFgxwljt0X8wH/kGgY0d9sLfDSXo05vUu54wlF1K6DtVz58mbQVHbMF40p
	avJIaCyjAU7HGX4Pjeqse4UWyVnn7B+Gb3qtLC5CxGsqLvdy6rgb9JIlYXvomJkDtM7nn0lwdt8
	2oBZpa/Hz3k+uKIQFn0fU2htj5uRb7dKy44QaI2sBXqLnZCPHBmC/ehe5k6bnYajItRMVbYsTGE
	cQIgoiebdicXXQqowbIhQ+3OSCBicHnwi+CUmE8bmaXuTQ5nRprtEiP3yxNJ1AbDaB6AKh+8QML
	ZVXhRE5q38AssGyVCPvoT/CGgRoiyzuUn75uw1znCZBvB0TR5UoZrOZx7GXPYbK+8es832Jd0ry
	OIsPtYZtregQwzZyGFjLuUPFP69JAUCBZORasGDodbOgEYvlB50lzdZ8kK8M5SYAsxUJdDRb7Yz
	ndTgk/fTPgELGR878Ei2jjFxo=
X-Received: by 2002:a05:7300:8a9f:b0:386:548e:e533 with SMTP id 5a478bee46e88-389bc354d6fmr4359494eec.18.1796891688147;
        Thu, 10 Dec 2026 00:34:48 -0800 (PST)
X-Received: by 2002:a05:7300:8a9f:b0:386:548e:e533 with SMTP id 5a478bee46e88-389bc354d6fmr4359464eec.18.1796891687543;
        Thu, 10 Dec 2026 00:34:47 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm17966346eec.12.2026.12.10.00.34.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:34:47 -0800 (PST)
Date: Thu, 10 Dec 2026 00:34:45 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Johan Hovold <johan@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Udipto Goswami <udipto.goswami@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        "cros-qcom-dts-watchers@chromium.org" <cros-qcom-dts-watchers@chromium.org>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/1] usb: dwc3: qcom: Keep wakeup option default off
Message-ID: <axpkJd66_QLQirsM@hu-petche-lv.qualcomm.com>
References: <avV0Y5dLG0HOD1ny@hu-petche-lv.qualcomm.com>
 <awT8VH-ZccQXmw-G@vbox>
 <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox>
 <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
 <axIqBQ5A2xrEd4XD@vbox>
 <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com>
 <axcyYOwVbbxyQfiF@vbox>
 <axfCYColv0KJx9YJ@hu-petche-lv.qualcomm.com>
 <axiumpTbLkCCiywh@vbox>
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
In-Reply-To: <axiumpTbLkCCiywh@vbox>
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a6429 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=QPki_ryM-J5duqJwKRkA:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 3qla-YhaTXfzrOG3xHLZH-LHNY7m0ANm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfXz2HwqLI2Otz+
 z655stzOy7k0JJoMpfXUaoZlu4TVZLMhITF5LKCd5wIVKRgNay3LmohzC2ucZ9cZtymIkerajPu
 44Srk5ynDN66jrXtuATzKLn/JXVoS0M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX2xrJ6AZvnG7E
 u79dY0hYieBwy8cg5TlSuAOv+6XRPbuTlPK6aKoLy2r1aIlymgVrIpFFc02kPeMYGLBTRuqS9DR
 UsNiHOA8O9+jKzcObG2juxY158plWKE+X9XKoxnMPEp2suGQDyA2mTdeFNMj7t82Hzk2kucKsck
 yHf5zP8e6Mnutd9ib3n1Sy4aFdeAyd13SfmTa5fw0W2r4P5V89FwwnczVxT5Gf1uYWscDb73QC8
 BIS+Q8Dj63sIJvDAoVyhdEonCnCnRfXAEPT17ggZ9Auyg1Zkuw6y1zANsxay5+97DElOLq2VlGu
 m40XFrBBSLBYOPAB1Q7li5XFpzVQvDLz1ry0C7MsiRXEHUH/kTHdIiXsCvQ69mjU+p1+vaUiIFK
 rQ5b0TOv9efzmwCg5Oc/7tHgQ2FRbIeocfDI/LHnG6N1qCYI03vZ6uZpMvRp1bnwmILZEw8VmTa
 fLCcFWrv52p+btAh3kg==
X-Proofpoint-ORIG-GUID: 3qla-YhaTXfzrOG3xHLZH-LHNY7m0ANm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033

On 26-12-09 02:25:49, Thinh Nguyen wrote:
> > > Yes for host mode. The wakeup restore in dwc3_host_init() can be moved
> > > to dwc3_gadget_exit(). 
> > 
> > We can't do such move if you want host's default wakeup option depends on
> > sys_wakeup value. When the gadget driver is bound, switch device to host
> > calls dwc3_gadget_exit() first, and dwc3_gadget_stop() later which disables
> > wakeup.
> 
> dwc3_gadget_stop() is called from usb_del_gadget() within
> dwc3_gadget_exit(), before the restore. So the order is fine.

Yes, you are right.

> 
> The dwc3 core is what knows whether a gadget driver is bound, so this
> shouldn't be deferred to the glue drivers (see commit f9aa41130ac6
> ("usb: dwc3: Properly set system wakeup")).
> 
> But fair point, we can avoid overwriting the user setting. How about
> dropping sys_wakeup, and only masking the wakeup in pm_prepare() when in
> device mode with no gadget driver bound, then restoring it in
> pm_complete()? The power/wakeup will then always reflect the user's
> setting in both modes.
> 
> Combining the changes from this discussion, something like this (not
> tested):
> 
> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index c061f31d4c55..8f694162a296 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -1800,8 +1800,6 @@ static void dwc3_get_properties(struct dwc3 *dwc)
>  	else
>  		dwc->sysdev = dwc->dev;
>  
> -	dwc->sys_wakeup = device_may_wakeup(dwc->sysdev);
> -
>  	dwc->has_lpm_erratum = device_property_read_bool(dev,
>  				"snps,has-lpm-erratum");
>  	device_property_read_u8(dev, "snps,lpm-nyet-threshold",
> @@ -2874,6 +2872,11 @@ void dwc3_pm_complete(struct dwc3 *dwc)
>  		reg |= DWC3_GUCTL3_SPLITDISABLE;
>  		dwc3_writel(dwc, DWC3_GUCTL3, reg);
>  	}
> +
> +	if (dwc->wakeup_masked) {
> +		device_wakeup_enable(dwc->sysdev);
> +		dwc->wakeup_masked = false;
> +	}
>  }
>  EXPORT_SYMBOL_GPL(dwc3_pm_complete);
>  
> @@ -2881,6 +2884,22 @@ int dwc3_pm_prepare(struct dwc3 *dwc)
>  {
>  	struct device *dev = dwc->dev;
>  
> +	/*
> +	 * Prevent unwanted system wakeup from connection detection when no
> +	 * gadget driver is bound.
> +	 */
> +	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
> +	    !dwc->gadget_driver && device_may_wakeup(dwc->sysdev)) {
> +		device_wakeup_disable(dwc->sysdev);
> +		dwc->wakeup_masked = true;
> +		return 0;
> +	}

Return 0 directly here may break below path, but it is tradeoff:
- Return 0 here let glue layer has chance to change wakeup setting, but
may increase system suspend/resume time if dwc3 has already auto suspended.
- Do not return here means glue layer may have no chance to change wakeup
setting at glue layer.

	/*
	 * Indicate to the PM core that it may safely leave the device in
	 * runtime suspend if runtime-suspended already in device mode.
	 */
	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE &&
	    pm_runtime_suspended(dev) &&
	    !dev_pinctrl(dev)) {
		dev_dbg(dwc->dev, "at %s, dwc3 auto suspended\n", __func__);
		return 1;
	}

Except for above concerns, I agree with other changes, and I tested the changes,
it works as expectation.

Peter
> +
> +	/* Let xhci follow the controller's wakeup setting */
> +	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_HOST && dwc->xhci)
> +		device_set_wakeup_enable(&dwc->xhci->dev,
> +					 device_may_wakeup(dwc->sysdev));
> +
>  	/*
>  	 * Indicate to the PM core that it may safely leave the device in
>  	 * runtime suspend if runtime-suspended already in device mode.
> diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
> index 294d2736cd28..7501c51403bb 100644
> --- a/drivers/usb/dwc3/core.h
> +++ b/drivers/usb/dwc3/core.h
> @@ -1185,7 +1185,7 @@ struct dwc3_glue_ops {
>   * @dis_split_quirk: set to disable split boundary.
>   * @enable_usb2_transceiver_delay: Set to insert a delay before the
>   *			assertion of the TxValid signal during a HS Chirp.
> - * @sys_wakeup: set if the device may do system wakeup.
> + * @wakeup_masked: set if system wakeup is masked during suspend.
>   * @wakeup_configured: set if the device is configured for remote wakeup.
>   * @suspended: set to track suspend event due to U3/L2.
>   * @susphy_state: state of DWC3_GUSB2PHYCFG_SUSPHY + DWC3_GUSB3PIPECTL_SUSPHY
> @@ -1445,7 +1445,7 @@ struct dwc3 {
>  	unsigned		dis_split_quirk:1;
>  	unsigned		enable_usb2_transceiver_delay:1;
>  	unsigned		async_callbacks:1;
> -	unsigned		sys_wakeup:1;
> +	unsigned		wakeup_masked:1;
>  	unsigned		wakeup_configured:1;
>  	unsigned		suspended:1;
>  	unsigned		susphy_state:1;
> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index 702cbc8475a8..9164698fffd8 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -3101,9 +3101,6 @@ static int dwc3_gadget_start(struct usb_gadget *g,
>  	dwc->gadget_driver	= driver;
>  	spin_unlock_irqrestore(&dwc->lock, flags);
>  
> -	if (dwc->sys_wakeup)
> -		device_wakeup_enable(dwc->sysdev);
> -
>  	return 0;
>  }
>  
> @@ -3119,9 +3116,6 @@ static int dwc3_gadget_stop(struct usb_gadget *g)
>  	struct dwc3		*dwc = gadget_to_dwc(g);
>  	unsigned long		flags;
>  
> -	if (dwc->sys_wakeup)
> -		device_wakeup_disable(dwc->sysdev);
> -
>  	spin_lock_irqsave(&dwc->lock, flags);
>  	dwc->gadget_driver	= NULL;
>  	dwc->max_cfg_eps = 0;
> @@ -4992,10 +4986,6 @@ int dwc3_gadget_init(struct dwc3 *dwc)
>  	else
>  		dwc3_gadget_set_speed(dwc->gadget, dwc->maximum_speed);
>  
> -	/* No system wakeup if no gadget driver bound */
> -	if (dwc->sys_wakeup)
> -		device_wakeup_disable(dwc->sysdev);
> -
>  	return 0;
>  
>  err5:
> diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
> index 2c6a7eee4072..eb7bb4a262b3 100644
> --- a/drivers/usb/dwc3/host.c
> +++ b/drivers/usb/dwc3/host.c
> @@ -220,14 +220,6 @@ int dwc3_host_init(struct dwc3 *dwc)
>  		goto err;
>  	}
>  
> -	if (dwc->sys_wakeup) {
> -		/* Restore wakeup setting if switched from device */
> -		device_wakeup_enable(dwc->sysdev);
> -
> -		/* Pass on wakeup setting to the new xhci platform device */
> -		device_init_wakeup(&xhci->dev, true);
> -	}
> -
>  	return 0;
>  err:
>  	platform_device_put(xhci);
> @@ -241,9 +233,6 @@ void dwc3_host_exit(struct dwc3 *dwc)
>  	if (!dwc->xhci)
>  		return;
>  
> -	if (dwc->sys_wakeup)
> -		device_init_wakeup(&dwc->xhci->dev, false);
> -
>  	dwc3_enable_susphy(dwc, true);
>  	platform_device_unregister(dwc->xhci);
>  	dwc->xhci = NULL;
> 
> 
> Thanks,
> Thinh

-- 

Thanks,
Peter Chen
