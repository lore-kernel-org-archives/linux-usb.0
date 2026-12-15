Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348016;
	b=rWm9Vbt9xlFoPYkqBxUIb4tnS4dGkAlxvvEue7l2unNImhpthI2kQOsSfZwUVCtTjnSh
	 LmUv5EKtWiGV232mMr8RnPHSlYI1vdresGDLE/cu/7r2SdGG0JsCLRcoyHNU43I0aSKc8
	 KQHVSftCGSEiS6A2X6fIao4q/ej734WrGsfx/tegKAqIzrvpEE4PADWH54F/CI34AIRfe
	 391jhzk9KefVC8lw0IekT9bgHYXnVAsh1PwQDzNXwQKdU+eoQ+t+8RxJO/KBNN1Nk3k+0
	 82wr+o3CLzcmxbm+npZJpdw7/OAzJn2aHals7j2dVOL3+BtqliV2udoOd2eyP8SdSeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UWR0GloHdTnxP65jk28s/X5O5Qe47F3I1SuHfSFN2bY=;
	b=XW2P4JRzrbsfcUDKSXYKnN8PMCXRd6la4NTCQbp1LolSY8Xmtz3LXzGc493HDGiUOSui
	 F6y0WbzphAX2yonMG5Qp61WxjP8l76CRi34q6VmcEyEchBC5lFn6zeITUN3WMoxl7evZu
	 SqeHxdakGqLpVazi5brtfeaNZVnRmymtVYnY5DT+q4HDpbL1pYeH+anSY9nLacR1V2p5y
	 JiANMaZj7uAZwYfRuXWLe+YEIp5fWxgP+p8hcHbnna5Qgu4VIMIAsRFYdomUDXC/iD6La
	 Wvf7tuUpLf2qlc7nqOA+FmVJTahjP88QqxnQQ2gVbIn5WjnXf3lMcz0jkYgxaUmxOkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSeAw8TM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpILw9Ia;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDA3606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSeAw8TM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpILw9Ia
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1oDF469209
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:20:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWR0GloHdTnxP65jk28s/X5O5Qe47F3I1SuHfSFN2bY=; b=dSeAw8TMbMx2+Hqi
	PQD2AU+fJMq+fDfeVUtmY6aZcAfJNLJPkJ29ow5WNurVvpgDsU1L9ACmCH12IFWL
	TNYOtMA3/BrjGA9Hc12LqwVgONV1SObMH3NJeM/3KX3Y8HnhARWfg1vkB4+4j4F+
	LsvhM5fCWJ3hpwHuHdx1pWPOmmr1cxJSgACo1c3yMIs8jxC1MLo1P1a6BPOa5P1s
	lLvIdNnuxQf+OG54eAQQkkA5SgKkJVDHzqQuhtdsx0363J9yujEAiRiqIjdh+3N7
	Ww6NTE79ADEuNQBWA5IMcDU/ATkwt7yD/GVBoe11rFQBI2cN4EVWwaWe0HJM6o5x
	OT5bDw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt2sa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:20:14 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so1330264a91.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:20:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348014; x=1797952814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWR0GloHdTnxP65jk28s/X5O5Qe47F3I1SuHfSFN2bY=;
        b=jpILw9IaGpFM8h6ZzDu4W4goIUb8NAOYfsCDW/ZQfnO9JTMemn5uitLo2bMh6+ZrqR
         aw1b64s7poxeMchRfn05VszlrC7CMVV0Iy7DGzuDWo9AhgVsGE8SQJPBcaTEfrJALR82
         QTBmrQtsq4gzLoVp4cfGtxO1qhZ+RJKeJjTJbQYSV0G25dccEZu8HdEvNEhjwr6gVxcg
         K7Lp6W9d/ZhESp5CX0yKX/BZPVWcgB3apSPc1nj5HhqXZka75SI6y2Nrsnrs9ylobrFk
         WuDY7gkKoGb1Mk+N/wfeISq3Il1eeVU9nIC9GMaP7+SPOxTfbIXXq0xwqUD6Xf3juNiT
         NCNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348014; x=1797952814;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWR0GloHdTnxP65jk28s/X5O5Qe47F3I1SuHfSFN2bY=;
        b=C2+M/tc0SKvK/m6tMTqjmWy58oxEMluGz3u+YgotE+38QQEFPvnRFG+zsk3AmWnmSW
         0RByYiYW528A4Fu0NxBsYoCqdkrmmooj/+c5bBJOlGTHfLg3aqSkZXs04uT+XWPTBb/H
         VrLc2SzHTts25IOeCbJA5qnj1zoXOtmx1FfpLNOgEf8lluwUhUODCQLWJ/5xC3snX16u
         g/aT23mHhvWKJfA2/PJXvi+AAu3H9GVoA2E6+O6O/GLiHB7TA392LYH7qfWhPes/ZSix
         YUKyNKPgDnfdgGN9ngSni6xZ4d7gKvH2RudUrsJbiOIfwTaPOuhzBLn788pkDSY9j/01
         qwfg==
X-Forwarded-Encrypted: i=1; AL+hErFmER3IjcpKunc9GB/hP2s9aRZi7k/TdE73Z8ZS9NxGwQmdmDNvNkOsn6Nnfi7iuOValCrlk4JduIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNszNbvRKwK2FpmiMbQWnsveEF2A5rjkDJwxu/gM7v/6vcfCdN
	8YDwUf76Uw1ukb5Smo8i9II+raHHIRlfHsJHRuqjlyGIB2WycMp5nBpm86ptNzWfKHRwLfqGMUD
	oY64ZCppwTRfg3VBSU302H186hqT1TGPbg62LyypDT9LS5Rn9Qq/JcqEZ5Na/2+M=
X-Gm-Gg: AZFdTZfeSilv1dABRl1Gvz0jJSawXFpp/exTpz7WTTavN3wbBeUAD/EKgNXHyyEbvPi
	OOvbf8c3XaGT4txjxJwFWd7+yOH2LcgKlEP7MhryQBAFdt3NypWI15bTIfkMoWaCOCTO4zvWwgl
	JSPE+d4Z5cJtLoRYQCWzop+RQRYlo2aExKQdfAphR+/Y5fM1M/H7IyS2CPu3xaXottA7vwKv3q3
	RRHDVTeFa1R/QJCinr1wns3c3LkQdQ/pjq2EsXMnUq8BbKRJYuFbCnPjQmLS9cwwqWIwKvBpYoP
	3cxEY0slK604LwCzhSLRB4YV2pQkUh+5sv9VDGw1boG1HOfFo6Atacnpw7n8Q8mONZ8XUb+eT6b
	XL89xuzn8B7dTOURIe4y0qDbhbNnJrg3fKN5DgaqbyBQJ4lIW3Sr+zYP/ly3rqkLz1PNcSFYlji
	RdQsJY2Y/om1aq73YWLmvBurGauAb9EsxULZJdow==
X-Received: by 2002:a17:90b:390e:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b8ea030b48mr8403115a91.66.1797348013606;
        Tue, 15 Dec 2026 07:20:13 -0800 (PST)
X-Received: by 2002:a17:90b:390e:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b8ea030b48mr8403081a91.66.1797348012990;
        Tue, 15 Dec 2026 07:20:12 -0800 (PST)
Received: from [10.218.48.51] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm4720014a91.10.2026.12.15.07.20.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:20:12 -0800 (PST)
Message-ID: <43aa4d95-278f-41a3-9702-b7e1be1f0efe@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:50:08 +0530
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/3] usb: dwc3: cascade USB role to PHYs with
 phy_set_mode_ext
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Marek Vasut <marex@nabladev.com>, linux-usb@vger.kernel.org,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-stm32@st-md-mailman.stormreply.com,
        Pankaj Dev <pankaj.dev@st.com>
References: <20261215-dwc3-phy-set-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com>
 <20261215-dwc3-phy-set-mode-ext-v2-v5-3-fbaf1679a0a3@foss.st.com>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <20261215-dwc3-phy-set-mode-ext-v2-v5-3-fbaf1679a0a3@foss.st.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: LSwb3nfLWM8ei1DDxAX3-uw9WgtUWnkA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXzFCkTLAC2oJn
 gPXo8DaYfu2Go7d2hUkH5F7jB/rjcBXYm02xUOlVOeObl7DyI8aofr6mekFa90+d7qGB6BW2pLi
 mHQ0XdMTgaH5ChxZ8b61iIP+/WsaQ+Q=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215aae cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=8b9GpE9nAAAA:8 a=rtj0fhvKnOHdz3vdKJ0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXzz4OJ+CyBCND
 LI0L2gushLVjpY5bQ1pY2vHRFo/d/cqEbXyO4226YUWiMB9+a0wJFUk4yk7W6ZQ1ybanmCEm6ho
 2v7CL0gg+PTPtn6b87cLoI46IjSVEBN0O1XdNBUbdIwmB/UcK9loJbKbZQ+0wwWhoWtllOje+NZ
 OXmW/oDfAL8Q0hPLsjFstBKocbE7ndSYV/ti98UPPbO/84rWn0qXTwewMm9+E8F5VmB1jSDd88h
 KBr9MczcGP3Q/VcJmNjtRu4NZZgSKmeHEnVvOpyySo4fFqspKDr92Q6v9zRd4O0vzDFDEeY9r0n
 akGxy55OfAKIRbcY0QCvgmUdY91EMjXsLVX+IzL9CuBOYUX4Z7X6kAaK2QUKOp7sil8zN+QgBgO
 iz115ZjYBQuZ/0oNchKEU2dJqpEvFM9x50HeLw1nw0wkqGP0+a6jdKVsCu/FcRP12UizORZduvS
 /WacIFOykKKG8IlIkuQ==
X-Proofpoint-ORIG-GUID: LSwb3nfLWM8ei1DDxAX3-uw9WgtUWnkA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060



On 12/15/2026 8:28 PM, Fabrice Gasnier wrote:
> Pass the USB role to the generic PHYs through phy_set_mode_ext(), so
> role-aware PHYs can update their state on each role-switch event,
> including USB_ROLE_NONE when the controller mode itself does not change.
> 
> When the glue sets role_aware_phy:
> - pass the USB role as submode, including on native OTG role changes,
> - set the PHYs to host mode before dwc3_host_init(), as xHCI no longer
>    does it (role_aware_phy implies skip_phy_init),
> - repeat the PHY mode update on role changes that keep the same mode,
> - keep requested_role in sync with the requested mode,
> - use dwc3_set_role() for the configured host/device default, the
>    initial extcon state and debugfs host/device writes, so the PHYs
>    never get a stale or unset role.
> Other platforms keep a 0 submode (as with phy_set_mode()), the existing
> dwc3_set_mode() calls and glue notifications.
> Set role_aware_phy for stm32mp25.
> 
> Aim is to support role-switch for stm32mp25, to properly enable/disable
> pull-up on D+ and Vbus valid entry of the PHYs depending on usb-role:
> USB_ROLE_NONE, USB_ROLE_DEVICE or USB_ROLE_HOST.
> 

IIUC, the submode is not intended for passing the ROLE although dwc3 
doesn't yet define anything for submode. If this is intended for 
stm32pm25, then instead of affecting all targets, this can be done in 
the glue layer adding hooks while doing set mode. Or another cleaner 
approach would be to add phy_opts for usb and pass on the role 
information via phy configure.

Regards,
Krishna,



> Signed-off-by: Pankaj Dev <pankaj.dev@st.com>
> Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
> ---
> Changes in v5:
> - Enable role_aware_phy for stm32mp25 with a fixup_properties() hook,
>    since glue drivers no longer provide a dwc3_properties value.
> - Set role-aware PHYs to host mode before dwc3_host_init(), on role
>    switch and native OTG paths, as xHCI no longer sets the PHY mode.
> 
> Changes in v3:
> - The patch depends on STM32MP2 dwc3-generic-plat glue series
> - Run the PHY mode update on same-mode role changes only when the glue
>    sets the new role_aware_phy property (added by the previous patch).
>    role_aware_phy implies skip_phy_init, so xHCI's usb_add_hcd() no
>    longer resets the role to USB_ROLE_NONE (Sashiko).
> - Enable role_aware_phy for stm32mp25 in dwc3-generic-plat
> - For role_aware_phy, keep requested_role in sync with the requested
>    mode, so a superseded role is not passed to the PHYs (Sashiko).
> - For role_aware_phy, use dwc3_set_role() for the initial extcon
>    state (Sashiko).
> - Use dwc3_set_role() for the default role and debugfs host/device
>    writes only for role_aware_phy, so other platforms keep the
>    existing dwc3_set_mode() calls and glue notifications.
> - Pass USB_ROLE_HOST/USB_ROLE_DEVICE to the PHYs on native OTG role
>    changes in dwc3_otg_update() (Sashiko).
> - Pass the USB role as submode only for role_aware_phy, other platforms
>    keep a 0 submode as before.
> - Pass the role through the new dwc3_phy_set_mode() helper rather than
>    open-coding the PHY loops (Sashiko).
> 
> Changes in v2:
> - Rebased on usb-testing as v1 conflicts with "usb: dwc3: Notify the
>    glue of role changes from the mode switch work"
> - Adaptation, e.g. dropped submode variable and dwc3_set_mode_ext() as
>    similar implementation exist now, e.g. requested_role variable and
>    dwc3_set_role().
> - Handle the debugfs host/device roles
> ---
>   drivers/usb/dwc3/core.c              | 50 +++++++++++++++++++++++++++---------
>   drivers/usb/dwc3/debugfs.c           | 17 +++++++-----
>   drivers/usb/dwc3/drd.c               | 35 ++++++++++++++++++++-----
>   drivers/usb/dwc3/dwc3-generic-plat.c |  7 +++++
>   4 files changed, 84 insertions(+), 25 deletions(-)
> 
> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index d2171cc15fdf..89557ebd102e 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -188,20 +188,25 @@ void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy)
>   }
>   EXPORT_SYMBOL_GPL(dwc3_set_prtcap);
>   
> -static void dwc3_phy_set_mode(struct dwc3 *dwc, enum phy_mode mode)
> +static void dwc3_phy_set_mode(struct dwc3 *dwc, enum phy_mode mode,
> +			      enum usb_role role)
>   {
>   	int i;
>   
> +	/* Only role-aware PHYs get the USB role, others keep a 0 submode */
> +	if (!dwc->role_aware_phy)
> +		role = USB_ROLE_NONE;
> +
>   	if (mode == PHY_MODE_USB_DEVICE) {
> -		phy_set_mode(dwc->usb2_generic_phy[0], mode);
> -		phy_set_mode(dwc->usb3_generic_phy[0], mode);
> +		phy_set_mode_ext(dwc->usb2_generic_phy[0], mode, role);
> +		phy_set_mode_ext(dwc->usb3_generic_phy[0], mode, role);
>   		return;
>   	}
>   
>   	for (i = 0; i < dwc->num_usb2_ports; i++)
> -		phy_set_mode(dwc->usb2_generic_phy[i], mode);
> +		phy_set_mode_ext(dwc->usb2_generic_phy[i], mode, role);
>   	for (i = 0; i < dwc->num_usb3_ports; i++)
> -		phy_set_mode(dwc->usb3_generic_phy[i], mode);
> +		phy_set_mode_ext(dwc->usb3_generic_phy[i], mode, role);
>   }
>   
>   static void __dwc3_set_mode(struct work_struct *work)
> @@ -233,8 +238,20 @@ static void __dwc3_set_mode(struct work_struct *work)
>   	if (!desired_dr_role)
>   		goto out;
>   
> -	if (desired_dr_role == dwc->current_dr_role)
> +	if (desired_dr_role == dwc->current_dr_role) {
> +		if (!dwc->role_aware_phy)
> +			goto out;
> +
> +		/*
> +		 * Update role-aware PHYs state on each role-switch event, including USB_ROLE_NONE
> +		 * when the controller mode itself does not change.
> +		 */
> +		if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_HOST)
> +			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
> +		else if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE)
> +			dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, requested_role);
>   		goto out;
> +	}
>   
>   	if (desired_dr_role == DWC3_GCTL_PRTCAP_OTG && dwc->edev)
>   		goto out;
> @@ -290,6 +307,10 @@ static void __dwc3_set_mode(struct work_struct *work)
>   
>   	switch (desired_dr_role) {
>   	case DWC3_GCTL_PRTCAP_HOST:
> +		/* For role-aware PHYs, turn the PHY into HOST before calling dwc3_host_init */
> +		if (dwc->role_aware_phy)
> +			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
> +
>   		ret = dwc3_host_init(dwc);
>   		if (ret) {
>   			dev_err(dwc->dev, "failed to initialize host\n");
> @@ -297,7 +318,7 @@ static void __dwc3_set_mode(struct work_struct *work)
>   			if (dwc->usb2_phy)
>   				otg_set_vbus(dwc->usb2_phy->otg, true);
>   
> -			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
> +			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
>   
>   			if (dwc->dis_split_quirk) {
>   				reg = dwc3_readl(dwc, DWC3_GUCTL3);
> @@ -313,7 +334,7 @@ static void __dwc3_set_mode(struct work_struct *work)
>   
>   		if (dwc->usb2_phy)
>   			otg_set_vbus(dwc->usb2_phy->otg, false);
> -		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
> +		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, requested_role);
>   
>   		ret = dwc3_gadget_init(dwc);
>   		if (ret)
> @@ -342,9 +363,14 @@ static void __dwc3_queue_mode(struct dwc3 *dwc, u32 mode, enum usb_role role,
>   
>   	spin_lock_irqsave(&dwc->lock, flags);
>   	dwc->desired_dr_role = mode;
> -	if (notify_glue) {
> +	/*
> +	 * Role-aware PHYs get requested_role as submode: keep it in sync with
> +	 * the mode, so a superseded role is neither passed to the PHYs, nor
> +	 * to the glue.
> +	 */
> +	if (notify_glue || dwc->role_aware_phy) {
>   		dwc->requested_role = role;
> -		dwc->requested_role_pending = true;
> +		dwc->requested_role_pending = notify_glue;
>   	}
>   	spin_unlock_irqrestore(&dwc->lock, flags);
>   
> @@ -1688,7 +1714,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
>   
>   		if (dwc->usb2_phy)
>   			otg_set_vbus(dwc->usb2_phy->otg, false);
> -		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
> +		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, USB_ROLE_DEVICE);
>   
>   		ret = dwc3_gadget_init(dwc);
>   		if (ret)
> @@ -1700,7 +1726,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
>   
>   		if (dwc->usb2_phy)
>   			otg_set_vbus(dwc->usb2_phy->otg, true);
> -		dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
> +		dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, USB_ROLE_HOST);
>   
>   		ret = dwc3_host_init(dwc);
>   		if (ret)
> diff --git a/drivers/usb/dwc3/debugfs.c b/drivers/usb/dwc3/debugfs.c
> index 01ebd73198e0..e66d3f9c4ccc 100644
> --- a/drivers/usb/dwc3/debugfs.c
> +++ b/drivers/usb/dwc3/debugfs.c
> @@ -432,6 +432,7 @@ static ssize_t dwc3_mode_write(struct file *file,
>   	struct seq_file		*s = file->private_data;
>   	struct dwc3		*dwc = s->private;
>   	u32			mode = 0;
> +	enum usb_role		role = USB_ROLE_NONE;
>   	char			buf[32];
>   
>   	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
> @@ -440,16 +441,20 @@ static ssize_t dwc3_mode_write(struct file *file,
>   	if (dwc->dr_mode != USB_DR_MODE_OTG)
>   		return count;
>   
> -	if (!strncmp(buf, "host", 4))
> +	if (!strncmp(buf, "host", 4)) {
>   		mode = DWC3_GCTL_PRTCAP_HOST;
> -
> -	if (!strncmp(buf, "device", 6))
> +		role = USB_ROLE_HOST;
> +	} else if (!strncmp(buf, "device", 6)) {
>   		mode = DWC3_GCTL_PRTCAP_DEVICE;
> -
> -	if (!strncmp(buf, "otg", 3))
> +		role = USB_ROLE_DEVICE;
> +	} else if (!strncmp(buf, "otg", 3)) {
>   		mode = DWC3_GCTL_PRTCAP_OTG;
> +	}
>   
> -	dwc3_set_mode(dwc, mode);
> +	if (role == USB_ROLE_NONE || !dwc->role_aware_phy)
> +		dwc3_set_mode(dwc, mode);
> +	else
> +		dwc3_set_role(dwc, mode, role);
>   
>   	return count;
>   }
> diff --git a/drivers/usb/dwc3/drd.c b/drivers/usb/dwc3/drd.c
> index 55036466ec7a..25a35cd34b3a 100644
> --- a/drivers/usb/dwc3/drd.c
> +++ b/drivers/usb/dwc3/drd.c
> @@ -382,6 +382,12 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
>   		dwc3_otg_host_init(dwc);
>   		spin_unlock_irqrestore(&dwc->lock, flags);
>   		dwc3_pre_set_role(dwc, USB_ROLE_HOST);
> +		/* For role-aware PHYs, turn the PHY into HOST before calling dwc3_host_init */
> +		if (dwc->role_aware_phy) {
> +			for (i = 0; i < dwc->num_usb2_ports; i++)
> +				phy_set_mode_ext(dwc->usb2_generic_phy[i],
> +						 PHY_MODE_USB_HOST, USB_ROLE_HOST);
> +		}
>   		ret = dwc3_host_init(dwc);
>   		if (ret) {
>   			dev_err(dwc->dev, "failed to initialize host\n");
> @@ -390,8 +396,10 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
>   				otg_set_vbus(dwc->usb2_phy->otg, true);
>   			for (i = 0; i < dwc->num_usb2_ports; i++) {
>   				if (dwc->usb2_generic_phy[i]) {
> -					phy_set_mode(dwc->usb2_generic_phy[i],
> -						     PHY_MODE_USB_HOST);
> +					phy_set_mode_ext(dwc->usb2_generic_phy[i],
> +							 PHY_MODE_USB_HOST,
> +							 dwc->role_aware_phy ?
> +							 USB_ROLE_HOST : USB_ROLE_NONE);
>   				}
>   			}
>   		}
> @@ -406,7 +414,9 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
>   		if (dwc->usb2_phy)
>   			otg_set_vbus(dwc->usb2_phy->otg, false);
>   		if (dwc->usb2_generic_phy[0])
> -			phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
> +			phy_set_mode_ext(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE,
> +					 dwc->role_aware_phy ?
> +					 USB_ROLE_DEVICE : USB_ROLE_NONE);
>   		dwc3_pre_set_role(dwc, USB_ROLE_DEVICE);
>   		ret = dwc3_gadget_init(dwc);
>   		if (ret)
> @@ -420,14 +430,17 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
>   static void dwc3_drd_update(struct dwc3 *dwc)
>   {
>   	int id;
> +	u32 mode;
>   
>   	if (dwc->edev) {
>   		id = extcon_get_state(dwc->edev, EXTCON_USB_HOST);
>   		if (id < 0)
>   			id = 0;
> -		dwc3_set_mode(dwc, id ?
> -			      DWC3_GCTL_PRTCAP_HOST :
> -			      DWC3_GCTL_PRTCAP_DEVICE);
> +		mode = id ? DWC3_GCTL_PRTCAP_HOST : DWC3_GCTL_PRTCAP_DEVICE;
> +		if (dwc->role_aware_phy)
> +			dwc3_set_role(dwc, mode, id ? USB_ROLE_HOST : USB_ROLE_DEVICE);
> +		else
> +			dwc3_set_mode(dwc, mode);
>   	}
>   }
>   
> @@ -503,15 +516,23 @@ static int dwc3_setup_role_switch(struct dwc3 *dwc)
>   {
>   	struct usb_role_switch_desc dwc3_role_switch = {NULL};
>   	u32 mode;
> +	enum usb_role role = USB_ROLE_NONE;
>   
>   	dwc->role_switch_default_mode = usb_get_role_switch_default_mode(dwc->dev);
>   	if (dwc->role_switch_default_mode == USB_DR_MODE_HOST) {
>   		mode = DWC3_GCTL_PRTCAP_HOST;
> +		role = USB_ROLE_HOST;
>   	} else {
> +		if (dwc->role_switch_default_mode == USB_DR_MODE_PERIPHERAL)
> +			role = USB_ROLE_DEVICE;
>   		dwc->role_switch_default_mode = USB_DR_MODE_PERIPHERAL;
>   		mode = DWC3_GCTL_PRTCAP_DEVICE;
>   	}
> -	dwc3_set_mode(dwc, mode);
> +
> +	if (role == USB_ROLE_NONE || !dwc->role_aware_phy)
> +		dwc3_set_mode(dwc, mode);
> +	else
> +		dwc3_set_role(dwc, mode, role);
>   
>   	dwc3_role_switch.fwnode = dev_fwnode(dwc->dev);
>   	dwc3_role_switch.set = dwc3_usb_role_switch_set;
> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
> index 506e20874278..2ae4df13f881 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c
> @@ -275,8 +275,15 @@ static const struct dwc3_generic_config eic7700_dwc3 =  {
>   	.init = dwc3_eic7700_init,
>   };
>   
> +static void dwc3_stm32mp25_fixup_properties(struct dwc3 *dwc,
> +					    struct dwc3_properties *props)
> +{
> +	props->role_aware_phy = true; /* Implies skip_phy_init */
> +}
> +
>   static const struct dwc3_generic_config stm32mp25_dwc3 =  {
>   	.init = dwc3_stm32mp25_init,
> +	.fixup_properties = dwc3_stm32mp25_fixup_properties,
>   };
>   
>   static const struct of_device_id dwc3_generic_of_match[] = {
> 

