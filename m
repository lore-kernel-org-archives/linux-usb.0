Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191234;
	b=QbjT1t9FCSboBDi36RQ1Kk0dzmg+bBSPFhNQqw05NosVUDNdxfUoJNXkcdYK0Qyor4V2
	 Tdz86ydiDyyJRFmIVxQL7yH91YNX9A7nDSZvbYxEbUcw8M7fFCmGcaFwbbOdVLKKT/WWN
	 vDHQPwUPOTGb3ef5QaSbuhLwYsfjBR7CvcW+3l9/kmzdnrccpr9NOXSwVG1RqkDe38/+j
	 5u/jGaE5N50LgQtQkoJUXlf6e05YzR+ZCGBUVGWVm4jBv8adNrbUKSFcnA/YOPyj27Cmg
	 uX1yD+0tG5FsLrJ6CY7TU22MglrZg3vocn/MioEKeIr4nQaGazw0xmIDD2B/gsGgYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191234;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4KsTdL0WhEPPxpmVOKdVUz+/DAS3yKCySXTA/Y4MZb4=;
	b=dxa6WzwGGmbikn3452W3maKrwoNiMWgv3u3vFiujAQm5rGha8BOjIIdOvONPgkvs2EER
	 ZottKOfc+nmRQIL2OLDhkQV/w3H4UsxhLKlt2TyHV/oE5JeLWsZSIcbrvv7SrAefaFMwz
	 rgVDv8IIsdfr5SSMohwOwOj5RSImVFwY+R48CXReJfWgKaF1Zvuk31zpMt5Ah4t2QXrQr
	 USmSNowcIJ6xmznUnurILtUgTmdernj26ykrEtgAcYVPkTBkiBHvcaBb0zF4TiZzrQ5Gs
	 uCfXq0J5W4mNzAfbrvD1oGgg1qSJ0l3t7wuO6VNaOsspLJOj23FmltH/c/FlUdNrK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JV0J7J2w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yg5BdLu2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C142A606A320
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 09:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C142A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JV0J7J2w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yg5BdLu2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP863EB2015824
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 09:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4KsTdL0WhEPPxpmVOKdVUz+/
	DAS3yKCySXTA/Y4MZb4=; b=JV0J7J2wVBvYs2zqlGDNgttQjJl1tGTKyAQO6tuw
	KYVP6ZvqFg41r6IQoTGsCJKOjou7+pCot2umKuS7P+OX+yKBBT32nXrzwl5Pj3lk
	UhFfO9N4Mri5nMuQc1+ra377fMXaYH6NzX6hvh4qnyPNi5dQ1eUk8bpg2hxg8gz8
	ilqC8T87eNyUnvQmBA6ucequd3KWXJTD0B3h07CrWF0NtqYNGOoic0qVQTGusFVt
	Lijs3+JRkknlUw9JGLdQShQj/3g7tvwBj8ZWdGIqgBZjSEUSB4ZSPbDP03DIZkoA
	QahpRw5MYKuVcVFpKa+o0Ge5didZCGiUHATQP/D1JEWDrA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992sm01-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 09:33:53 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa164ef9bso3938807eec.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 01:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798191232; x=1798796032; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4KsTdL0WhEPPxpmVOKdVUz+/DAS3yKCySXTA/Y4MZb4=;
        b=Yg5BdLu2wwmxxXpORATsj54CHlAXcxNpbW0Vij6u8xjyhHUlJFvxGbafwcn2unvs4d
         ahu5K9Wt2dgvCZtYAAgX64JWZ4BH9oW1eaGmHoB5xND7tJ5QSnFoZn56rr4US3Ao9GM7
         HtA7wcGsWo4/rtXgRSKs3zZACjXoP/R2HRglh4NfGAxzvHkkgPfs+gL0R2yp5PwV/7FD
         s7HKnb+GumH91WH4P9ue/jgE+8/QL7OlszPY0MCEUV5GeUBB+SYWvwyUAtjnX/DYcrGE
         7m8qM6JaA8YznTNE82DNuxJMy92M0r+w2ueS/pv+25/8qvq6yIhNS//pheFIcMHUqY1p
         kjcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798191232; x=1798796032;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4KsTdL0WhEPPxpmVOKdVUz+/DAS3yKCySXTA/Y4MZb4=;
        b=XFOifEEI3vG89/n/NqXNqO8qppC613OXNvSKKsg2INKkmRtp4+ZTYClfO7kXXBY0hy
         e7GW594ly7NvzotWRCKi0hTM+idfFlaFvtA+9s6+nDMlG2MHYWUCQ2lYGH0vrJ21S8xu
         7aDuBpymj9IC6xAS3C9mvjm4T3K2zAGQoZEVSusFfPUGLzOTBB047nlv6pRv+gDTe4tL
         hlTKEXgb407RcM5g5NTf/mFysAj2d5McoSLcKXtkr4XxrRixEEwAEvdC+8Fsb2s7AZXw
         2V6sIbu7jCnHnvlkgaJI/RumesDRH2r9GokXSLxgNBX6TC38Z+bm1z+8bao+ZdR/ySn9
         tq7w==
X-Forwarded-Encrypted: i=1; AL+hErGYylnzKTWfXbOJP9Cih1/1fNy5hG4AG3WCIXqisexbFhVxlRbV+KFmOCN65uAjt0dz9PSQhaRdo2I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdh5m4sOoWK/3d+1zm/gCxbDt9y2xENIkJi/wyF1IHPfp9e4Ab
	L3ZuosgU6cOBuaOuYcV9v5oSlZSjDMZxC+GKEAr++5efDcjMmwFnNNkW48wZtR28d2D0zdrHIYF
	9cFhpnparbcHBZcjDfjIisNX3IOVehmoDtTHcElY4gHC0zS4PL9XYtKTIFvyQ7q4ZJQhXTZIcGC
	U5
X-Gm-Gg: AZFdTZfXlTOxXs6xE0co+Z78wCWl1vpBjECD+W0ozyol9hEBuYGbCAUImICSpypENok
	e0iqpmeUXZVB54VrB8cP3M3+iP+KSIsNSpZ+/Qz79m1wFrpJoSy16qWKYwmMEi128zQak20l0aY
	Clv1uE+RSot48AUBVExdOZAuxo9CdUu60EwnHS18QhWQsR+Lfm+ynPdRTdQD4niNOUcSoV34xfx
	1htE9KqHqQJrtOKy88QxRibTDsQGY/IvCawYdA40DvviWTLH5e3IEMZKuOfw2rCBqNKF0u5zrmV
	6CVpOOmyx4SaEIXlLUlqbNzjUySpCRQ0L4NDdjjOs9c/7A9s+lRk/VveMZ2tqKLYXDRmCOntmf8
	z0zCS5ccGYeyAO6q0M0bN8yKRnf5rKh0cQ4olT2etBbl+gqEO15N7EMpJBAXC0mFl9fF31HkH61
	23Iz/DqULoj4KQOM1riGDRu6WDcmsA8GNs
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38b278cb80amr16340323eec.19.1798191232263;
        Fri, 25 Dec 2026 01:33:52 -0800 (PST)
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38b278cb80amr16339545eec.19.1798191217706;
        Fri, 25 Dec 2026 01:33:37 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm31252192eec.0.2026.12.25.01.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:33:37 -0800 (PST)
Date: Fri, 25 Dec 2026 01:33:35 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: jens.glathe@oldschoolsolutions.biz
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: dwc3: qcom: Base vbus override on the next role
Message-ID: <ay44b3cW-8_11pQ9@hu-petche-lv.qualcomm.com>
References: <20261222-usb_dwc3_vbus_override-v1-1-1b4c7948b255@oldschoolsolutions.biz>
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
In-Reply-To: <20261222-usb_dwc3_vbus_override-v1-1-1b4c7948b255@oldschoolsolutions.biz>
X-Proofpoint-ORIG-GUID: gC1r3WLfWhKeNJiurBEsSuWXrgYd8S01
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e3881 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gxl3bz0cAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RSSkt-DQGHFiAgqJt-4A:9
 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfX7WAWgTJ8pv6l
 eBeYDE5AuUVFyMWA8PsOS15IWg2gZzm9VMZCUg4vSDDD0gudO775WZVmsgStGnHs9/ktV1GEXu+
 cgNCS4pCiXPrXVxn08jUfwVYXEtYdrY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfXxaS2gs6+/OBE
 IGQRfDf82TuQUYUcJM6bgr4pbnwd6o53Bw6Sr77Bs1MWDiMvTO75luLChdHFFKNmr9k+C7E4Igj
 kSqv0uzrlZdgFln9fXpZVrZ1gtn2dJC4B1Co4Ba0LQFfz1DLFPTSzyk/9TI0aWIQwFDA2M4f/Uf
 OvuNdzm4j7WMu4FCK69KOSUqn+ZUjbKANWBmmyw6xLkbL4uTzai7ka6VEer5j++xZUW09OP0O+B
 faGgCU3pHr9XjaNCXYbSX7zFvHn+Fn9AxESWOGTmYVHZtaeMZWd5lldFeK6wNv6wWBf2jdY4kN0
 K+MoxqaOFq54uJOYY7oobkIvIP/ufcg7hVQjOv2KoJr6K9AVJUi5NRiSbUaT6nJlPqzF0Ja/4O/
 jwq4upAQkaPtLge0vH8j0MCQJOPfsssAvxviJd5owsdtv9izeAy1PkA+5ElQxkKt35lvLHIU4kt
 Ck1lJrWVw20iFqkTTBg==
X-Proofpoint-GUID: gC1r3WLfWhKeNJiurBEsSuWXrgYd8S01
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250037

On 26-12-22 21:43:09, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> dwc3_qcom_set_role_notifier() decides whether to set the QSCRATCH vbus
> override from the current role instead of the role being entered. Leaving
> device mode clears it as intended, but any switch away from host or none
> sets it, including none -> host. A dual-role port that enters host mode
> through the role switch then runs xHCI with UTMI_OTG_VBUS_VALID,
> SW_SESSVLD_SEL and LANE0_PWR_PRESENT forced.
> 
> On the X1E001DE devkit with usb_1_ss1 configured as otg, the root hubs
> come up on attach but no connect is ever seen on either the USB 2.0 or
> the USB 3 port, while the same port works with dr_mode = "host".
> 
> Set the override only when entering device mode and clear it for every
> other role, which matches what the commit adding the callback describes.
> 
> Fixes: 21188e8d6d75 ("usb: dwc3: qcom: Implement glue callbacks to facilitate runtime suspend")
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

It is better add: Cc: stable@vger.kernel.org
> ---
>  drivers/usb/dwc3/dwc3-qcom.c | 5 +----
>  1 file changed, 1 insertion(+), 4 deletions(-)
> 
> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index d9f7bfcdc0cd3..484b05cf18875 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -653,10 +653,7 @@ static void dwc3_qcom_set_role_notifier(struct dwc3 *dwc, enum usb_role next_rol
>  		return;
>  	}
>  
> -	if (qcom->current_role == USB_ROLE_DEVICE)
> -		dwc3_qcom_vbus_override_enable(qcom, false);
> -	else if (qcom->current_role != USB_ROLE_DEVICE)
> -		dwc3_qcom_vbus_override_enable(qcom, true);
> +	dwc3_qcom_vbus_override_enable(qcom, next_role == USB_ROLE_DEVICE);

Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>

Peter
>  
>  	pm_runtime_mark_last_busy(qcom->dev);
>  	pm_runtime_put_sync(qcom->dev);
> 
> ---
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> change-id: 20261222-usb_dwc3_vbus_override-79e85719d33e
> 
> Best regards,
> -- 
> Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> 
> 

-- 

Thanks,
Peter Chen
